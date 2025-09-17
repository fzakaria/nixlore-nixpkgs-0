From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigsegv: disable stackoverflow tests on x86_64-darwin
Date: Wed, 17 Sep 2025 09:12:05 +0000
Message-ID: <442969.rc2354851218@nixpkgs.nixlore.dev>
In-Reply-To: <442969.rc2349913185@nixpkgs.nixlore.dev>
References: <442969@nixpkgs.nixlore.dev> <442969.rc2349913185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442969#discussion_r2354851218
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix
> @@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
>  
>    patches = if enableSigbusFix then [ ./sigbus_fix.patch ] else null;
>  
> +  # stackoverflow tests fail on Rosetta, preventing Hydra from building x86_64-darwin binaries
> +  preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
> +    if [[ $(uname -m) != x86_64 ]] ; then

Running sysctl inside `if` ignores error like `command not found`. I moved the test into a variable. Could you please test if the patch gets applied on Rosetta now?
