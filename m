From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenglrecorder: fix build against cmake 4
Date: Tue, 07 Oct 2025 08:31:12 +0000
Message-ID: <449352.rc2409840648@nixpkgs.nixlore.dev>
In-Reply-To: <449352.patch.339e21ce779f@nixpkgs.nixlore.dev>
References: <449352@nixpkgs.nixlore.dev> <449352.patch.339e21ce779f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449352#discussion_r2409840648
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

P sure the """rule""" is to only use `fetchpatch2` when there's a legitimate reason why `fetchpatch` wouldn't work, i.e. a patch that does renames. Don't see why `fetchpatch2` would be necessary here.
