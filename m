From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doit: modernize
Date: Sun, 18 Oct 2026 20:26:35 +0000
Message-ID: <522810.c6254745977@nixpkgs.nixlore.dev>
In-Reply-To: <522810@nixpkgs.nixlore.dev>
References: <522810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522810#issuecomment-6254745977
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it caused minor `doit.tests` eval failure:

```
$ nix build --no-link -f. doit.tests
error:
       … while evaluating the attribute 'check'
         at pkgs/development/python-modules/doit/default.nix:57:5:
           56|     # hangs on darwin
           57|     check = finalAttrs.finalPackage.overridePythonAttrs (_: {
             |     ^
           58|       doCheck = !stdenv.hostPlatform.isDarwin;

       … while evaluating the attribute 'finalPackage.overridePythonAttrs'
         at pkgs/stdenv/generic/make-derivation.nix:236:40:
          235|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
          236|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |                                        ^
          237|       #              ^^^^

       error: attribute 'overridePythonAttrs' missing
       at pkgs/development/python-modules/doit/default.nix:57:13:
           56|     # hangs on darwin
           57|     check = finalAttrs.finalPackage.overridePythonAttrs (_: {
             |             ^
           58|       doCheck = !stdenv.hostPlatform.isDarwin;
```
