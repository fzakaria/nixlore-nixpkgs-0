From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Tue, 30 Sep 2025 08:41:23 +0000
Message-ID: <445583.rc2390362178@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.07850aa99344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2390362178
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +assert lib.assertOneOf "displayServer" displayServer [
> +  "x11"
> +  "wayland"
> +];
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ringboard";

Question:

Can we reuse the same `pname` for both X11 and Wayland versions, even if the Wayland version is exposed as [ringboard-wayland](https://github.com/NixOS/nixpkgs/pull/445583/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R12743)?
