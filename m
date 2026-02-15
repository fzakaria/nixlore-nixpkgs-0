From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: move environment variables into env for structuredAttrs
Date: Sun, 15 Feb 2026 08:28:14 +0000
Message-ID: <489960.c3903739208@nixpkgs.nixlore.dev>
In-Reply-To: <489960@nixpkgs.nixlore.dev>
References: <489960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489960#issuecomment-3903739208
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 28704cc41e98cb303de1a8fd80a5b75e878807e5 broke `lixStatic.aws-sdk-cpp.tests` eval on` master as:

```
$ nix-instantiate -A lixStatic.aws-sdk-cpp.tests
error:
       … while evaluating the attribute 'arrow-cpp'
         at pkgs/by-name/aw/aws-sdk-cpp/package.nix:125:19:
          124|     tests = {
          125|       inherit nix arrow-cpp;
             |                   ^
          126|       cmake-find-package = stdenv.mkDerivation {

       … while evaluating a branch condition
         at pkgs/top-level/splice.nix:59:11:
           58|           # on to splice them together.
           59|           if lib.isDerivation defaultValue then
             |           ^
           60|             augmentedValue

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at pkgs/stdenv/generic/make-derivation.nix:82:22:
           81|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
           82|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |                      ^
           83|       #              ^^^^
```
