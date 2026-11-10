From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smb1r: init at 1.1-stable
Date: Tue, 10 Nov 2026 17:48:39 +0000
Message-ID: <576597.rc4528439250@nixpkgs.nixlore.dev>
In-Reply-To: <576597.patch.4ab5eccb5b29@nixpkgs.nixlore.dev>
References: <576597@nixpkgs.nixlore.dev> <576597.patch.4ab5eccb5b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576597#discussion_r4528439250
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smb1r/package.nix b/pkgs/by-name/sm/smb1r/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +}:
> +let
> +  inherit (godotPackages_4_6) godot export-template;
> +  preset = if stdenv.hostPlatform.isLinux then "Linux x86" else throw "unsupported platform";
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "smb1r";
> +  version = "1.1-stable";

Since the version has a suffix, we might want to use `nix-update-script` just so we know the bot will pick up on new versions.

`passthru.updateScript = nix-update-script { };`
