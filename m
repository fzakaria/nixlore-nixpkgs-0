From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_22
Date: Tue, 22 Sep 2026 15:42:08 +0000
Message-ID: <565667.c5779455814@nixpkgs.nixlore.dev>
In-Reply-To: <565667@nixpkgs.nixlore.dev>
References: <565667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565667#issuecomment-5779455814
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum yes that's not expected, only Node.js needs rebuilding to be able to test that. Can you try the following from your `repro` dir:
```sh
"$(nix-build -E '(import <nixpkgs> {}).nodejs-slim.overrideAttrs {
  hardeningDisable = [ "zerocallusedregs" ];
}')/bin/node" -e 'require("node-addon-require-builtin").requireBuiltin("fs")'
```
