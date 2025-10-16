From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: added pkgconfig
Date: Thu, 16 Oct 2025 16:56:35 +0000
Message-ID: <452456.rc2436731228@nixpkgs.nixlore.dev>
In-Reply-To: <452456.patch.cf387b1aed88@nixpkgs.nixlore.dev>
References: <452456@nixpkgs.nixlore.dev> <452456.patch.cf387b1aed88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452456#discussion_r2436731228
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httplib/package.nix b/pkgs/by-name/ht/httplib/package.nix
> @@ -17,18 +18,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  pkgconfigItems = [
> +    (makePkgconfigItem rec {
> +      name = "httplib";
> +      inherit (finalAttrs) version;
> +      cflags = [ "-I${variables.includedir}" ];
> +      variables = rec {
> +        prefix = placeholder "out";
> +        includedir = "''${prefix}/include";

```
[johnrtitor@build01:~]$ cat /nix/store/lpsf87yvsh2fzpbpchz352w5kmc6052p-httplib-0.19.0/lib/pkgconfig/httplib.pc
includedir=''/nix/store/lpsf87yvsh2fzpbpchz352w5kmc6052p-httplib-0.19.0/include
prefix=/nix/store/lpsf87yvsh2fzpbpchz352w5kmc6052p-httplib-0.19.0

Cflags: -I''/nix/store/lpsf87yvsh2fzpbpchz352w5kmc6052p-httplib-0.19.0/include
Description: C++ header-only HTTP/HTTPS server and client library
Name: httplib
Version: 0.19.0
```
