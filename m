From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Fri, 23 Oct 2026 06:09:39 +0000
Message-ID: <576185.rc4356662213@nixpkgs.nixlore.dev>
In-Reply-To: <576185.patch.a14c81d4a7bf@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev> <576185.patch.a14c81d4a7bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#discussion_r4356662213
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
> @@ -92,6 +92,10 @@ buildBazelPackage {
>        verible/verilog/tools
>    '';
>  
> +  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    patchShebangs $bazelOut/external/rules_cc~/cc/private/toolchain/generate_system_module_map.sh

can  you make that `.../rules_cc*/...` because in later versions of bazel (once we switch to that), this has a different suffix (`/rules_cc+/` instead of `/rules_cc~/`)

Also, don't make it dependent on the host platform, this always should be applied.
