From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Tue, 28 Jul 2026 17:33:30 +0000
Message-ID: <482741.rc3667834661@nixpkgs.nixlore.dev>
In-Reply-To: <482741.rc2814285136@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev> <482741.rc2814285136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#discussion_r3667834661
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix

If you were talking about the vendorHash = null line, then the answer is it is needed. If you removed, you get this error.

```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'mender-artifact-4.3.0'
         whose name attribute is located at /home/sean/personal-repos/nixpkgs-contrib/add-mender-artifact/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'configurePhase' of derivation 'mender-artifact-4.3.0'
         at /home/sean/personal-repos/nixpkgs-contrib/add-mender-artifact/pkgs/build-support/go/module.nix:245:7:
          244|
          245|       configurePhase =
             |       ^
          246|         args.configurePhase or (

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: buildGoModule: vendorHash is missing

```
