From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 13 Aug 2026 19:55:48 +0000
Message-ID: <552103.c5285696798@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-5285696798
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not one in a public git repo yet, but here is a (lightly redacted) version of a fully working one!

```nix
{
	config,
	lib,
	pkgs,
	...
}: let
	services = import ../services.nix;
	svc = services.proxied.stalwart;
	secrets = config.sops.secrets;

	ports = {
		smtp-relay = 25;
		smtp-submission = 465;
		imap = 993;
		pop3 = 995;
		sieve = 4190;
	};

	# incredibly useful helpers
	set = elements: builtins.listToAttrs (map (element: { name = element; value = true; }) elements);
	list = elements: builtins.listToAttrs (
		lib.lists.zipListsWith (index: element: { name = toString index; value = element; }) (lib.lists.range 1 (builtins.length elements)) elements
	);
	variant = type: value: { "@type" = type; } // value;
in {
	imports = [
		../../../feat/stalwart.nix
		../../../feat/stalwart-provision.nix
	];

	services = {
		stalwart = {
			enable = true;
			package = pkgs.stalwart_0_16;
			user = "stalwart";
			group = "stalwart";
			settings = variant "PostgreSql" {
				host = "/var/run/postgresql";
				port = config.services.postgresql.settings.port;
				database = "stalwart";
				authUsername = "stalwart";
				authSecret = variant "None" {};
			};
			# env file setting STALWART_PUBLIC_URL and STALWART_RECOVERY_{MODE,MODE_PORT,ADMIN}
			environmentFile = config.sops.templates.stalwart-env.path;
			stateVersion = "26.11";
		};
		stalwart.provision = let
			perms = import ./permissions.nix;
		in {
			enable = true;
			url = "http://localhost:${toString svc.local-port}/";
			username = "admin";
			passwordFile = secrets.stalwart-fallback-admin-secret.path;

			singletons = {
				SystemSettings = {
					defaultHostname = svc.domain;
					defaultDomainId = "#user-domain";
					# ok so it turns out this makes it expect PROXY protocol, which makes it fail when we poke the local port directly
					#proxyTrustedNetworks = set [ "127.0.0.0/8" "::1/128" ];
					proxyTrustedNetworks = set [];
				};
				Authentication = {
					directoryId = "#dir-kanidm";
					defaultUserRoleIds = set [ "#role-user" ];
					defaultGroupRoleIds = set [ "#role-group" ];
					defaultTenantRoleIds = set [];
					defaultAdminRoleIds = set [ "#role-system-admin" ];
					maxAppPasswords = null;
					maxApiKeys = null;
				};
				Http = {
					# makes it read the Forwarded/X-Forwarded-For headers that nginx is sending
					useXForwarded = true;
				};
			};
			objects = {
				NetworkListener = {
					reconcile = true;
					match = [ "name" ];
					objects = let
						listener = name: protocol: port: tls: {
							name = name;
							inherit protocol;
							bind = set [ "[::]:${toString port}"];
							tlsImplicit = tls;
						};
					in {
						mgmt = listener "management" "http" svc.local-port false;
						smtp-relay = listener "relay" "smtp" ports.smtp-relay false;
						smtp-submission = listener "submission" "smtp" ports.smtp-submission true;
						imap = listener "imap" "imap" ports.imap true;
						pop3 = listener "pop3" "pop3" ports.pop3 true;
						sieve = listener "sieve" "manageSieve" ports.sieve false;
					};
				};
				AcmeProvider = {
					reconcile = true;
					match = [ "challengeType" ];
					objects = {
						acme-dns = {
							challengeType = "Dns01";
							contact = set [ "postmaster@redactedsystemdomain.com" ];
						};
					};
				};
				DnsServer = {
					reconcile = true;
					objects = {
						dns-cloudflare = variant "Cloudflare" {
							description = "stella cloudflare";
							secret = variant "File" {
								filePath = secrets.stalwart-cloudflare-api-token.path;
							};
						};
					};
				};
				Domain = {
					reconcile = true;
					match = [ "name" ];
					objects = let
						days2millis = days: 90 * 24 * 60 * 60 * 1000;

						dkimManagement = variant "Automatic" {
							selectorTemplate = "v{version}-{algorithm}-{date-%Y%m%d}";
							rotateAfter = days2millis 90;
							retireAfter = days2millis 7;
							deleteAfter = days2millis 30;
						};
					in {
						system-domain = {
							isEnabled = true;
							name = "redactedsystemdomain.com";
							aliases = {};
							logo = null;
							description = "services";

							catchAllAddress = "all@redactedsystemdomain.com";
							reportAddressUri = "mailto:postmaster";
							directoryId = null;
							subAddressing = variant "Enabled" {};

							dnsManagement = variant "Automatic" { dnsServerId = "#dns-cloudflare"; };
							certificateManagement = variant "Automatic" { acmeProviderId = "#acme-dns"; };
							inherit dkimManagement;
						};
						user-domain = {
							isEnabled = true;
							name = "redacteduserdomain.com";
							aliases = {};
							logo = null;
							description = "services";

							catchAllAddress = "all@redacteduserdomain.com";
							reportAddressUri = "mailto:postmaster";
							directoryId = null;
							subAddressing = variant "Enabled" {};

							dnsManagement = variant "Manual" {};
							#certificateManagement = variant "Automatic" { acmeProviderId = "#acme-dns"; };
							certificateManagement = variant "Manual" {};
							inherit dkimManagement;
						};
					};
				};
				Directory = {
					reconcile = true;
					match = [ "description" ];
					objects = {
						dir-kanidm = variant "Oidc" {
							description = "${services.proxied.kanidm.domain}";
							issuerUrl = "https://${services.proxied.kanidm.domain}/oauth2/openid/stalwart-webui/";
							requireAudience = "stalwart-webui";
							requireScopes = set [ "openid" "email" "profile" ];
							claimUsername = "email";
							usernameDomain = null;
							claimName = "name";
							claimGroups = "stalwart-groups";
						};
					};
				};
				Role = {
					reconcile = true;
					match = [ "description" ];
					objects = {
						role-group = {
							description = "group";
							roleIds = set [];
							enabledPermissions = set perms.group;
							disabledPermissions = set [];
						};
						role-user = {
							description = "user";
							roleIds = set [ "#role-group" ];
							enabledPermissions = set perms.user;
							disabledPermissions = set [];
						};
						role-system-admin = {
							description = "system admin";
							roleIds = set [];
							enabledPermissions = set (perms.tenant-admin ++ perms.system-admin);
							disabledPermissions = set [];
						};
					};
				};
			};
		};
		kanidm.provision = {
			groups = {
				stalwart-users.present = true;
				stalwart-admins.present = true;
			};
			systems.oauth2.stalwart-webui = {
				present = true;
				public = true;
				displayName = svc.domain;
				originUrl = "https://${svc.domain}/account/oauth/callback";
				originLanding = "https://${svc.domain}";
				preferShortUsername = false;
				enableLocalhostRedirects = false;
				enableLegacyCrypto = false;
				allowInsecureClientDisablePkce = false;
				scopeMaps = {
					stalwart-users = [
						"openid"
						"email"
						"profile"
					];
				};
				removeOrphanedClaimMaps = true;
				claimMaps = {
					stalwart-groups = {
						joinType = "array";
						valuesByGroup = {
							stalwart-admins = [ "admins" ];
						};
					};
				};
			};
		};
		postgresql = {
			enable = true;

			ensureDatabases = [ "stalwart" ];
			ensureUsers = [
				{
					name = "stalwart";
					ensureDBOwnership = true;
				}
			];
		};
	};

	environment.systemPackages = with pkgs; [ stalwart-cli ];

	sops = let
		owner = {
			owner = "stalwart";
			group = "stalwart";
		};
	in {
		secrets = {
			stalwart-fallback-admin-secret = {
				sopsFile = ../secrets.yaml;
			} // owner;
			stalwart-cloudflare-api-token = {
				sopsFile = ../secrets.yaml;
			} // owner;
		};
		templates = {
			stalwart-env = {
				content = ''
					STALWART_RECOVERY_MODE=0
					STALWART_RECOVERY_MODE_PORT=${toString svc.local-port}
					STALWART_RECOVERY_ADMIN=admin:${config.sops.placeholder.stalwart-fallback-admin-secret}
					STALWART_PUBLIC_URL=https://${svc.domain}
				'';
			} // owner;
		};
	};

	networking.firewall.allowedTCPPorts = builtins.attrValues ports;
}
```
