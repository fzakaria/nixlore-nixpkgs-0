From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Mon, 02 Nov 2026 17:10:40 +0000
Message-ID: <579319.rc4445362058@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4419540822@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4419540822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4445362058
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  versionCheckHook,
> +
> +  foundationdb,
> +  stalwart-migrate,
> +  cacert,
> +
> +  withFoundationDb ? false,
> +  withEnterprise ? true,

I'm with NickCao here that stalwart-migrate should default to the OSS variant. I'm migrating my server right now and ran into this issue:
```
Nov 02 18:06:27 rpi5 stalwart[156245]: Server startup error (server.startup-error): details = The data store was created by the Stalwart AGPL3/SEL edition and cannot be opened by this edition.
```
