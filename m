From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: gstreamer plugin for asset protocol
Date: Sat, 31 Jan 2026 10:05:21 +0000
Message-ID: <483356.rc2749312872@nixpkgs.nixlore.dev>
In-Reply-To: <483356.patch.8c38b9355c16@nixpkgs.nixlore.dev>
References: <483356@nixpkgs.nixlore.dev> <483356.patch.8c38b9355c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483356#discussion_r2749312872
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -49,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    passthru = {
>      # See ./doc/hooks/tauri.section.md
>      hook = callPackage ./hook.nix { cargo-tauri = finalAttrs.finalPackage; };
> +    gst-plugin = callPackage ./gst-plugin.nix { };

This broke:
```console
nixpkgs ❯ nix eval -f . cargo-tauri_1.hook
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'gst-plugin' missing
       at /home/gep/nixpkgs/pkgs/by-name/ca/cargo-tauri/hook.nix:43:62:
           42|         # Not picked up automatically by the wrappers from the propagatedBuildInputs.
           43|         --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${cargo-tauri.gst-plugin}/lib/gstreamer-1.0/"
             |                                                              ^
           44|       )

       note: trace involved the following derivations:
       derivation 'tauri-hook'
```

I noticed in https://nixpkgs-update-logs.nix-community.org/opentabletdriver/2026-01-31.log.

Edit: breakage was in another line
