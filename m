From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Sat, 10 Oct 2026 22:23:25 +0000
Message-ID: <564994.rc4239415622@nixpkgs.nixlore.dev>
In-Reply-To: <564994.patch.16023b7c0ee1@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev> <564994.patch.16023b7c0ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#discussion_r4239415622
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -1,111 +1,183 @@
> [...]
> -    ''
> -    + lib.optionalString (!stdenv.hostPlatform.isLinux) ''
> -      wrapProgram $out/bin/roc --prefix PATH : ${lib.makeBinPath [ stdenv.cc ]}
> -    '';
> +    local flagsArray=("-j$NIX_BUILD_CORES")
> +    concatTo flagsArray zigBuildFlags zigDefaultCpuFlag zigDefaultOptimizeFlag
> +    echoCmd 'zig install flags' "''${flagsArray[@]}"
> +    TERM=dumb zig build "''${flagsArray[@]}" --prefix "$out" --verbose

[more a question than a suggestion] is this written this way because roc does not use `zig build install`? if so, makes sense; just having a little bit of trouble wrapping my head around this one.
