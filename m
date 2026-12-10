From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 10 Dec 2026 19:22:06 +0000
Message-ID: <552103.c7597681760@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7597681760
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sounds like the sorting is not taking memberTenantId into account. mmm.. i will do some testing
>
> and just to double check, you've got `services.stalwart.provision.enterprise = true;`?

Yes, `services.stalwart.provision.enterprise = true`. See my full config below.

Stalwart Nix Config
For actually applying this config, you'll have to replace the domains `mgmt-domain.test` (line 8) and `domain-one.test` (line 25) with real ones, since Stalwart refuses to use domains without a proper public suffix.
```Nix
{ config, lib, inputs, pkgs, ... }:
let
  stalwartHttpPort = 8080;
  # TODO: set to `true`
  acmeProduction = false;
  variant = type: value: { "@type" = type; } // value;
  primaryDomain = {
    name = "mgmt-domain.test";
    users = {
      "info" = {
        description = "Admin";
        roles = variant "Admin" {};
        credentials = [
          # variant ""
        ];
      };
    };
  };
  hostedDomains = let
    german = {
      locale = "de-DE";
      timeZone = "Europe/Berlin";
    };
  in {
    "domain-one.test" = {
      active = true;
      users = {
        mail = { description = "John Doe"; } // german;
      };
    };
  };
  activeDomains = (
    (lib.filterAttrs (domain: domainData: domainData.active or false) hostedDomains) //
    { "${primaryDomain.name}" = { users = primaryDomain.users; }; }
  );
in
{
  disabledModules = [
    "services/mail/stalwart.nix"
  ];
  # doc build fails due to conflicts between nixpkgs
  # and changes by the Stalwart module - disable for now
  documentation.nixos.enable = false;
  imports = [
    # use PR#552103 for a module supporting Stalwart 0.16/1.x for now
    "${inputs.nixpkgs-stalwart-mod}/nixos/modules/services/mail/stalwart/default.nix"
    "${inputs.nixpkgs-stalwart-mod}/nixos/modules/services/mail/stalwart/provision.nix"
  ];

  systemd.services.stalwart = {
    serviceConfig = {
      # required for the default Tracer to write its logfile(s)
      LogsDirectory = "stalwart";
    };
  };

  services.stalwart = {
    enable = true;
    openFirewall = true;
    stateVersion = "26.05";
    admin = {
      enable = true;
      username = "admin";
    };
    credentials = {
      "admin" = "/etc/credstore/stalwart.admin";
      "enterprise.apikey" = "/etc/credstore/stalwart.enterprise.apikey";
      "enterprise.licensekey" = "/etc/credstore/stalwart.enterprise.licensekey";
    } // lib.concatMapAttrs (
      domain: domainData: {
        "hetzner-dns-token.${domain}" = "/etc/credstore/stalwart.hetzner-dns-token.${domain}";
      }) activeDomains;
    url = "https://mail.${primaryDomain.name}/";
    package = pkgs.stalwart-enterprise;
    provision = {
      enable = true;
      enterprise = true;
      # Reload action currently broken
      reloadSettings = false;
      urls = [
        "http://[::1]:${builtins.toString stalwartHttpPort}"
      ];
      singletons = {
        Enterprise = {
          apiKey = variant "File" {
            filePath = "/run/credentials/stalwart.service/enterprise.apikey";
          };
          licenseKey = variant "File" {
            filePath = "/run/credentials/stalwart.service/enterprise.licensekey";
          };
        };
        SystemSettings = {
          defaultHostname = "mail.${primaryDomain.name}";
          defaultDomainId = "#domain-${primaryDomain.name}";
        };
        Http.clientIpSource = "xForwardedFor";
        Http.usePermissiveCors = true;
        MtaSts.mode = "enforce";
      };
      objects = {
        Tenant = {
          reconcile = true;
          match = [ "name" ];
          objects = lib.concatMapAttrs (domain: domainData: {
            "tenant-${domain}" = {
              name = domain;
            };
          }) activeDomains;
        };
        NetworkListener = {
           reconcile = true;
           match = [ "name" ];
           objects = {
             listener-mgmt = {
               name = "http";
               protocol = "http";
               bind = [ "[::1]:${builtins.toString stalwartHttpPort}" ];
               implicitTls = false;
             };
            listener-smtp-relay = {
              name = "relay";
              protocol = "smtp";
              bind = [ "[::]:25" ];
              # required for STARTTLS to work
              implicitTls = false;
            };
            listener-smtp-submissions = {
              name = "submissions";
              protocol = "smtp";
              bind = [ "[::]:465" ];
              implicitTls = true;
            };
            listener-imap = {
              name = "imap";
              protocol = "imap";
              bind = [ "[::]:993" ];
              implicitTls = true;
            };
            listener-sieve = {
              name = "sieve";
              protocol = "manageSieve";
              bind = [ "[::]:4190" ];
              implicitTls = true;
            };
          };
        };
        DnsServer = {
          reconcile = true;
          match = [ "@type" "description" ];
          objects = lib.concatMapAttrs (domain: domainData: {
            "dns-hetzner-${domain}" = variant "Hetzner" {
              description = "Hetzner DNS for zone ${domain}";
              secret = variant "File" {
                filePath = "/run/credentials/stalwart.service/hetzner-dns-token.${domain}";
              };
              memberTenantId = "#tenant-${domain}";
            };
          }) activeDomains;
        };
        Account = {
          reconcile = true;
          match = [
            "name"
            "domainId"
          ];
          objects = lib.concatMapAttrs (domain: domainData:
            (lib.concatMapAttrs ( user: userData: {
              "user-${user}@${domain}" = variant "User" userData // {
                name = user;
                domainId = "#domain-${domain}";
                memberTenantId = "#tenant-${domain}";
              };
            }) domainData.users)
          ) activeDomains;
        };
        AcmeProvider = {
          reconcile = true;
          match = [ "description" ];
          objects = lib.concatMapAttrs (domain: domainData: {
            "acme-letsencrypt-staging-${domain}" = {
              description = "Let's Encrypt Staging for ${domain}";
              directory = "https://acme-staging-v02.api.letsencrypt.org/directory";
              challengeType = "Dns01";
              contact = [ "postmaster@${primaryDomain.name}" ];
              memberTenantId = "#tenant-${domain}";
            };
            "acme-letsencrypt-${domain}" = {
              description = "Let's Encrypt Production for ${domain}";
              directory = "https://acme-v02.api.letsencrypt.org/directory";
              challengeType = "Dns01";
              contact = [ "postmaster@${primaryDomain.name}" ];
              memberTenantId = "#tenant-${domain}";
            };
          }) activeDomains;
        };
        Domain = {
          reconcile = true;
          match = [ "name" ];
          # objects = {};
          objects = lib.concatMapAttrs (domain: domainData: {
            "domain-${domain}" = {
              enable = true;
              name = "${domain}";
              catchAllAddress = "all@${domain}";
              reportAddressUri = "mailto:postmaster@${domain}";
              subAddressing = variant "Enabled" {};
              # directoryId = "#directory-${domain}";
              memberTenantId = "#tenant-${domain}";
              dnsManagement = variant "Automatic" {
                dnsServerId = "#dns-hetzner-${domain}";
                publishRecords = [
                  "mx"
                  "spf"
                  "dkim"
                  "dmarc"
                  "tlsa"
                  "srv"
                  "mtaSts"
                  "tlsRpt"
                  "autoConfig"
                  "autoConfigLegacy"
                  "autoDiscover"
                  # FIXME: currently disabled since the CAA config
                  # is very strict and would conflict with Caddy ACME
                  # TODO: verify, whether this has been resolved by CAA
                  # changes in Stalwart v1.0
                  # "caa"
                ];
              };
              certificateManagement = variant "Automatic" {
                acmeProviderId = if acmeProduction then "#acme-letsencrypt-${domain}" else "#acme-letsencrypt-staging-${domain}";
              };
              dkimManagement = variant "Automatic" (
                let
                  days2millis = days: days * 24 * 60 * 60 * 1000;
                in {
                  selectorTemplate = "v{version}-{algorithm}-{date-%Y%m%d}";
                  rotateAfter = days2millis 90;
                  retireAfter = days2millis 7;
                  deleteAfter = days2millis 30;
                }
              );
            };
          }) activeDomains;
        };
      };
    };
  };
}
```
