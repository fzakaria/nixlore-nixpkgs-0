From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenglrecorder: fix build against cmake 4
Date: Tue, 07 Oct 2025 08:31:23 +0000
Message-ID: <449352.rc2409841199@nixpkgs.nixlore.dev>
In-Reply-To: <449352.patch.339e21ce779f@nixpkgs.nixlore.dev>
References: <449352@nixpkgs.nixlore.dev> <449352.patch.339e21ce779f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449352#discussion_r2409841199
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libopenglrecorder/package.nix b/pkgs/by-name/li/libopenglrecorder/package.nix
> @@ -23,6 +24,15 @@ stdenv.mkDerivation {
>      sha256 = "13s2d7qs8z4w0gb3hx03n97xmwl07d4s473m4gw90qcvmz217kiz";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "support building against cmake 4";
> +      url = "https://github.com/Benau/libopenglrecorder/pull/14/commits/6101627e9952ec1a835dad38475f281878526052.patch?full_index=1";
> +      includes = [ "CMakeLists.txt" ];

This is the only file that gets changed by the patch, so this is unnecessary.
