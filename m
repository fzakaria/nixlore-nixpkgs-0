From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Tue, 07 Apr 2026 22:32:10 +0000
Message-ID: <501051.rc3048217261@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3037090085@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3037090085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3048217261
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yamtrack.nix b/nixos/modules/services/web-apps/yamtrack.nix
> @@ -0,0 +1,133 @@
> [...]
> +  inherit (lib) mkOption types mkIf;
> +in
> +{
> +  options.services.yamtrack = {
> +    enable = lib.mkEnableOption "Yamtrack";
> +    package = lib.mkPackageOption pkgs "yamtrack" { };
> +
> +    virtualHost = mkOption {

The point of this option is to choose which nginx virtualHost this module should configure to properly forward requests to yamtrack, not just to set the domain. There are quite a few other modules that do things this way:
[https://search.nixos.org/options?channel=25.11&query=virtualHost&show=services.tt-rss.virtualHost](https://search.nixos.org/options?channel=25.11&query=virtualHost&show=services.tt-rss.virtualHost)
