From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash-clipboard: init at 0.4.0; init module
Date: Sat, 30 Aug 2025 21:56:17 +0000
Message-ID: <438722.rc2312126365@nixpkgs.nixlore.dev>
In-Reply-To: <438722.patch.fd58da0cab6f@nixpkgs.nixlore.dev>
References: <438722@nixpkgs.nixlore.dev> <438722.patch.fd58da0cab6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438722#discussion_r2312126365
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash-clipboard/package.nix b/pkgs/by-name/st/stash-clipboard/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage rec {

`buildRustPackage` supports the `finalAttrs` pattern, which I think is prefferaable for this context. You can also put `version` in a `let  in` block and avoid both altogether.
