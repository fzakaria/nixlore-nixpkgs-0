From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ensemble-chorus: fix build with cmake4
Date: Tue, 21 Oct 2025 11:41:39 +0000
Message-ID: <454164.rc2447837102@nixpkgs.nixlore.dev>
In-Reply-To: <454164.patch.f8c8434b0e0b@nixpkgs.nixlore.dev>
References: <454164@nixpkgs.nixlore.dev> <454164.patch.f8c8434b0e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454164#discussion_r2447837102
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ensemble-chorus/package.nix b/pkgs/by-name/en/ensemble-chorus/package.nix
> @@ -31,6 +31,10 @@ stdenv.mkDerivation {
>      ./juice-cxx-packing-fix.diff
>    ];
>  
> +  cmakeFlags = [

If I understand correctly, this change will not fail when/if a new version comes out that makes it obsolete.
If you replace it by this:
```nix
  postPatch = ''
    substituteInPlace CMakeLists.txt --replace-fail \
      'cmake_minimum_required(VERSION "3.3")' \
      'cmake_minimum_required(VERSION 4.0)'
    substituteInPlace thirdparty/gsl-lite/CMakeLists.txt --replace-fail \
      'cmake_minimum_required( VERSION 3.0 FATAL_ERROR )' \
      'cmake_minimum_required(VERSION 4.0)'
    substituteInPlace thirdparty/jsl/CMakeLists.txt --replace-fail \
      'cmake_minimum_required(VERSION 3.3)' \
      'cmake_minimum_required(VERSION 4.0)'
  '';
```
, it will also build, while making sure we don't end up with an obsolete patch.

Agreed, there's a good chance this package will never get updated, since it "just works", but still.
