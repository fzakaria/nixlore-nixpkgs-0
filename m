From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: add missing `name` parameter to `runNixOSTest`
Date: Thu, 12 Mar 2026 08:28:55 +0000
Message-ID: <499179.patch.876ef756c15a@nixpkgs.nixlore.dev>
In-Reply-To: <499179@nixpkgs.nixlore.dev>
References: <499179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499179/commits/876ef756c15aceb92f9ec3068cfa295ebdd250a4
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, evaluation crashes:

```
error:
       … while evaluating the 'name' attribute of a derivation

        ...

       … while evaluating the option `name':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `name' was accessed but has no value defined. Try setting the option.
```
---
 nixos/doc/manual/development/writing-nixos-tests.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index f78d81c4fe39..2c81d10120ae 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -83,6 +83,7 @@ let
 
 in
 pkgs.testers.runNixOSTest {
+  name = "test";
   imports = [ ./test.nix ];
   defaults.services.foo.package = mypkg;
 }
