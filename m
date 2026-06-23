From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Tue, 23 Jun 2026 16:14:52 +0000
Message-ID: <531298.rc3461229989@nixpkgs.nixlore.dev>
In-Reply-To: <531298.patch.76f58eeb64e4@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev> <531298.patch.76f58eeb64e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#discussion_r3461229989
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -88,13 +86,17 @@ let
> [...]
>        for binary in ${builtins.concatStringsSep " " binaries}; do
>          patchelf \
>            --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
>            --set-rpath ${lib.makeLibraryPath neededLibraries}:${lib.getLib stdenv.cc.cc}/lib${lib.optionalString stdenv.hostPlatform.is64bit "64"}:$out \
>            $binary
>        done
>  
> +      echo '{"disable_plugin_host_3.3": true}' > Packages/Preferences.sublime-settings

Same. I assume this is overwriting some default settings? It'd be nice to explain what and/or why.

Again from https://github.com/NixOS/nixpkgs/pull/531298#issuecomment-4702340245, so cc @jtojnar for a wording suggestion
