From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Sat, 31 Jan 2026 00:35:43 +0000
Message-ID: <484501.rc2748581538@nixpkgs.nixlore.dev>
In-Reply-To: <484501.patch.a14dc9ae7420@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev> <484501.patch.a14dc9ae7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#discussion_r2748581538
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
> @@ -116,6 +116,12 @@ symlinkJoin {
>    passthru.tests.mpv-scripts-should-not-collide = buildEnv {
>      name = "mpv-scripts-env";
>      paths = lib.pipe mpvScripts [
> +      (lib.flip lib.removeAttrs [
> +        # Deprecated (intentionally throws when evaluating)
> +        "youtube-quality"
> +        # Collides with modernx
> +        "modernx-zydezu"

@Guanran928 are you aware of this and is this the correct fix?
