From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] removeBinaryBlobsHook: init
Date: Thu, 03 Dec 2026 15:20:44 +0000
Message-ID: <596565.rc4786916135@nixpkgs.nixlore.dev>
In-Reply-To: <596565.rc4777461597@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev> <596565.rc4777461597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565#discussion_r4786916135
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
> @@ -23,6 +23,8 @@ buildPythonPackage rec {
>  
>    doCheck = stdenv.hostPlatform.system == "x86_64-linux" && stdenv.hostPlatform.isGnu;
>  
> +  dontRemoveBinaryBlobs = true; # vendored binary blobs used for testing only

Good point, we can.
I added `allowBinaryBlobsIn`, name is to be bikeshed
