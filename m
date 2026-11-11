From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/acl: fix postPatch failure
Date: Wed, 11 Nov 2026 00:30:54 +0000
Message-ID: <586406.c6783267600@nixpkgs.nixlore.dev>
In-Reply-To: <586406@nixpkgs.nixlore.dev>
References: <586406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586406#issuecomment-6783267600
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried doing that, but this resulted in:

```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'acl-2.4.0'
         whose name attribute is located at /home/Generic/Projekte/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'args' of derivation 'acl-2.4.0'
         at /home/Generic/Projekte/nixpkgs/pkgs/build-support/vm/default.nix:435:9:
          434|         builder = "${bash}/bin/sh";
          435|         args = [
             |         ^
          436|           "-e"

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a function: «lambda @ /home/Generic/Projekte/nixpkgs/lib/customisation.nix:873:13»
```

Maybe this is the same problem as encountered by #462597?
