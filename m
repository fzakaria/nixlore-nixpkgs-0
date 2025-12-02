From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Restore tt-rss
Date: Tue, 02 Dec 2025 18:00:36 +0000
Message-ID: <457887.c3603309154@nixpkgs.nixlore.dev>
In-Reply-To: <457887@nixpkgs.nixlore.dev>
References: <457887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457887#issuecomment-3603309154
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those wanting/needing to use this right away:

 1. Add this repo as Nix channel: `nix-channel --add https://github.com/gileri/nixpkgs/archive/restore-tt-rss.tar.gz nixos-tt-rss-backport`
 2. Add the following NixOS module to load the updated module and patch the NixOS 25.11 incompatiblities:
```nix
{ config, lib, pkgs, ... } @ args:

let
	backportModule = import <nixos-tt-rss-backport/nixos/modules/services/web-apps/tt-rss.nix> (
		# Pass {opt}`services.tt-rss-backport` options as {opt}`services.tt-rss` to
		# original module
		args // {
			config = lib.attrsets.recursiveUpdate config {
				services.tt-rss = config.services.tt-rss-backport;
			};
		}
	);
in backportModule // {
	# Rename {opt}`services.tt-rss` to {opt}`services.tt-rss-backport` to
	# avoid conflict with removed module declaration added in NixOS 25.11
	options = {
		services.tt-rss-backport = backportModule.options.services.tt-rss;
	};
} // {
	# Add overlay with TT-RSS packages
	config = backportModule.config // {
		nixpkgs.overlays = [(final: prev: {
			tt-rss = prev.callPackage <nixos-tt-rss-backport/pkgs/by-name/tt/tt-rss/package.nix> {};
			tt-rss-plugin-auth-ldap = prev.callPackage <nixos-tt-rss-backport/pkgs/by-name/tt/tt-rss-plugin-auth-ldap/package.nix> {};
			tt-rss-plugin-data-migration = prev.callPackage <nixos-tt-rss-backport/pkgs/by-name/tt/tt-rss-plugin-data-migration/package.nix> {};
			tt-rss-plugin-feediron = prev.callPackage <nixos-tt-rss-backport/pkgs/by-name/tt/tt-rss-plugin-feediron/package.nix> {};
			tt-rss-plugin-ff-instagram = prev.callPackage <nixos-tt-rss-backport/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix> {};
			tt-rss-plugin-freshapi = prev.callPackage <nixos-tt-rss-backport/pkgs/by-name/tt/tt-rss-plugin-freshapi/package.nix> {};
			tt-rss-theme-feedly = prev.callPackage <nixos-tt-rss-backport/pkgs/by-name/tt/tt-rss-theme-feedly/package.nix> {};	
		})];
	};
} // {
	# Use `postgresql.service` instead of `postgresql.target` on NixOS 25.05
	#
	# REMOVE THIS ON NIXOS 25.11!
	imports = backportModule.imports ++ [{
		systemd.services.tt-rss = 
		let
			cfg = config.services.tt-rss-backport;
			mysqlLocal = cfg.database.createLocally && cfg.database.type == "mysql";
			pgsqlLocal = cfg.database.createLocally && cfg.database.type == "pgsql";
		in {
			requires = lib.mkForce (
				lib.optional mysqlLocal "mysql.service" ++
				lib.optional pgsqlLocal "postgresql.service"
			);
			
			after = lib.mkForce ([
					"network.target"
				] ++
				lib.optional mysqlLocal "mysql.service" ++
				lib.optional pgsqlLocal "postgresql.service"
			);
		};
	}];
} // {
	# Disable original module in NixOS 25.05
	disabledModules = [
		"services/web-apps/tt-rss.nix"
	];
}
```
 3. Configure `services.tt-rss-backport` instead of `services.tt-rss` in your system configuration
