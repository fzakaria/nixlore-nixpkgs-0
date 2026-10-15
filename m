From: "Anton-4" <Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Thu, 15 Oct 2026 18:13:42 +0000
Message-ID: <564994.rc4286638185@nixpkgs.nixlore.dev>
In-Reply-To: <564994.rc4239415622@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev> <564994.rc4239415622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#discussion_r4286638185
X-GitHub-Login: Anton-4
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

>  is this written this way because roc does not use zig build install? 

Yes, I have looked into it and it seems we have strayed from zig conventions a bit :smile: 
I would like change it but given that we are close to our 0.1 release, it seems wise to avoid that now.
I will add a comment though.
