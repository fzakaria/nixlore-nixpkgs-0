From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: Support setting custom media sub directories
Date: Tue, 06 Jan 2026 12:47:59 +0000
Message-ID: <477135.rc2664819341@nixpkgs.nixlore.dev>
In-Reply-To: <477135.patch.3dde085a74fc@nixpkgs.nixlore.dev>
References: <477135@nixpkgs.nixlore.dev> <477135.patch.3dde085a74fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477135#discussion_r2664819341
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -76,9 +76,44 @@ in
>      package = lib.mkPackageOption pkgs "immich" { };
>  
>      mediaLocation = mkOption {

Reusing `mediaLocation` here would break user configuration without clear notice of migration. Using a new option like `locations`, and add `lib.mkRenamedOptionModule`, would be much better.
