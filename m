From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: 2.1.1-unstable-2023-11-28 -> 2.1.1-unstable-2026-01-22
Date: Sun, 22 Feb 2026 23:47:27 +0000
Message-ID: <492911.rc2838666212@nixpkgs.nixlore.dev>
In-Reply-To: <492911.rc2838558113@nixpkgs.nixlore.dev>
References: <492911@nixpkgs.nixlore.dev> <492911.rc2838558113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492911#discussion_r2838666212
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix

I'm aware they say it supports 3.9 to 3.12. It does however, neither build on 3.12 nor 3.11, currently, at least not for nixpkgs. I tried.
If you know, why the runtime dependency check fails on any or all of them despite the dependencies having been declared, but it works on 3.13, please share. :shrug:

For some the culprit is transitive dependencies:
```
path '/home/jan/devel/nixpkgs/pkgs/development/python-modules/devpi-ldap' does not contain a 'flake.nix', searching up
warning: Git tree '/home/jan/devel/nixpkgs' is dirty
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/09mj9flsyb3fmw48j48x2m9kyc0b3rmq-source/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/09mj9flsyb3fmw48j48x2m9kyc0b3rmq-source/lib/customisation.nix:446:7:
          445|     // {
          446|       drvPath =
             |       ^
          447|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: sphinx-9.1.0 not supported for interpreter python3.11
       ```
