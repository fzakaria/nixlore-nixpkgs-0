From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: enable darwin build
Date: Sun, 08 Nov 2026 23:36:48 +0000
Message-ID: <579048.rc4508279286@nixpkgs.nixlore.dev>
In-Reply-To: <579048.rc4395762747@nixpkgs.nixlore.dev>
References: <579048@nixpkgs.nixlore.dev> <579048.rc4395762747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579048#discussion_r4508279286
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
> @@ -32,10 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      cargo-about
>      cargo-tauri.hook
> +    makeBinaryWrapper

It might be used in cargo-tauri.hook, but it's odd that it was in `buildInputs` and not `nativeBuildInputs` before.

Edit: nope. Maybe we can remove it for Linux?
