From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhd: init at 2.6.0-unstable
Date: Wed, 08 Oct 2025 04:54:26 +0000
Message-ID: <449643.rc2412498202@nixpkgs.nixlore.dev>
In-Reply-To: <449643.patch.075ebee9f2a7@nixpkgs.nixlore.dev>
References: <449643@nixpkgs.nixlore.dev> <449643.patch.075ebee9f2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449643#discussion_r2412498202
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openhd/package.nix b/pkgs/by-name/op/openhd/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +, poco
> +, withSDL2 ? false
> +, SDL2
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "OpenHD";
> +  version = "2.6-evo";

`2.6-evo` is a branch name, not a tag, so you should: 
- either change the version string to `LATESTTAG-unstable-YYYY-MM-DD` (while replacing the words in caps with latest tag (trim `v` prefix, if it's there), year, month and day the commit you're using was made)
- or use the latest tag itself
