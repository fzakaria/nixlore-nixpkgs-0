From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang-language-platform: update script with OTP version support
Date: Sun, 10 Aug 2025 18:00:56 +0000
Message-ID: <432544.c3172799504@nixpkgs.nixlore.dev>
In-Reply-To: <432544@nixpkgs.nixlore.dev>
References: <432544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432544#issuecomment-3172799504
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build
```
$ gh pr checkout 432544
$ nix repl -f .
nix-repl> pkgs.erlang-language-platform
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'erlang-language-platform-2025-04-02'
         whose name attribute is located at /shed/Projects/nixhome/nixpkgs/master/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'src' of derivation 'erlang-language-platform-2025-04-02'
         at /shed/Projects/nixhome/nixpkgs/master/pkgs/by-name/er/erlang-language-platform/package.nix:38:3:
           37|
           38|   src = fetchurl {
             |   ^
           39|     url = "https://github.com/WhatsApp/erlang-language-platform/releases/download/${version}/${release_name}.tar.gz";

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: erlang-language-platform does not support OTP major/minor version 27.3.4.2
```
