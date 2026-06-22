From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 12:38:50 +0000
Message-ID: <534075.rc3452247462@nixpkgs.nixlore.dev>
In-Reply-To: <534075.rc3450395283@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.rc3450395283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3452247462
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
> @@ -10,23 +10,39 @@
> [...]
>    enableShared ? !stdenv.hostPlatform.isStatic,
>    enableStatic ? stdenv.hostPlatform.isStatic,
> +  majorVersion ? "45",
>  }:
> +let
> +  sources = {
> +    "36" = {
> +      version = "36.0.11";

I checked this and `nix-update` works for updating the selected version and hashes.

The one issue was the new versioned package inheriting the broad updater, so I restricted `wasmtime_36` to only consider `36.x` releases. That keeps patch updates automatic without letting the pinned package jump to a newer major.
