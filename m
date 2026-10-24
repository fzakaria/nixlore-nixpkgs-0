From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dux-files: init at 2.0.0
Date: Sat, 24 Oct 2026 01:43:07 +0000
Message-ID: <576721.rc4365561167@nixpkgs.nixlore.dev>
In-Reply-To: <576721.patch.c78a5532d26f@nixpkgs.nixlore.dev>
References: <576721@nixpkgs.nixlore.dev> <576721.patch.c78a5532d26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576721#discussion_r4365561167
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dux-files.nix b/nixos/modules/programs/dux-files.nix
> @@ -0,0 +1,69 @@
> [...]
> +    enable = lib.mkEnableOption "Dux Files, a standalone file manager for Wayland";
> +
> +    package = lib.mkPackageOption pkgs "dux-files" { };
> +
> +    systemd = {
> +      enable = lib.mkEnableOption "starting Dux Files with the graphical session";
> +
> +      target = lib.mkOption {

Would it make sense to align `After=` and `PartOf=` with `programs.dux-files.systemd.target` as well? Currently, changing the target only affects `WantedBy`, while the packaged unit remains ordered after and tied to `graphical-session.target`. This could lead to unexpected lifecycle behavior when using a different target.
