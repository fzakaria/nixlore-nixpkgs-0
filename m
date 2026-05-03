From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sun, 03 May 2026 16:09:11 +0000
Message-ID: <507754.rc3178382953@nixpkgs.nixlore.dev>
In-Reply-To: <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.patch.10d9c5372a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3178382953
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install_name_tool -add_rpath ${onnxruntime}/lib \
> +      "$out/Applications/Handy.app/Contents/MacOS/handy"
> +  '';
> +
> +  passthru = {
> +    frontendDeps = stdenv.mkDerivation {

Hmm I bet https://github.com/NixOS/nixpkgs/pull/376299 could help to make this derivation easier to maintain. Could you link to it in a comment please? And please subscribe to the "status" of it so you would be able to transition to the suggested `bun.` builders if and when that PR finally gets merged.
