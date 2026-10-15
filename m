From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Thu, 15 Oct 2026 18:44:59 +0000
Message-ID: <564994.rc4286939489@nixpkgs.nixlore.dev>
In-Reply-To: <564994.rc4239415622@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev> <564994.rc4239415622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#discussion_r4286939489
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

no worries! i don't think y'all have to change anything. i just wanted to make sure i understood why it was different from our default hook, that's all.
