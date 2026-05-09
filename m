From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: add updateScript
Date: Sat, 09 May 2026 16:26:32 +0000
Message-ID: <509753.c4412989495@nixpkgs.nixlore.dev>
In-Reply-To: <509753@nixpkgs.nixlore.dev>
References: <509753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509753#issuecomment-4412989495
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the script and nix file to factor out the base URL, so it is not repeated. 

On re-testing the package, I noticed that `mas` actually has a new version, which the script identified:
```
Going to be running update for following packages:
 - mas-6.0.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - mas-6.0.1: UPDATING ...
 - mas-6.0.1: DONE.

Packages updated!
```
```
diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index 46492a2b0663..3079768e13bf 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -11,7 +11,7 @@

 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mas";
-  version = "6.0.1";
+  version = "7.0.0";

   src =
     let
@@ -19,11 +19,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       sources = {
         x86_64-darwin = fetchurl {
           url = "${baseUrl}-x86_64.pkg";
-          hash = "sha256-7+iDBr4GG5bdTuAlAmMQkEkIzVgLo2+DEdravClaLtQ=";
+          hash = "sha256-m8od4ftuoZyeC517fIUkkCDJ7WWp1DTC70CJai8zlfk=";
         };
         aarch64-darwin = fetchurl {
           url = "${baseUrl}-arm64.pkg";
-          hash = "sha256-BZ9UE8H28kjqiMNdLDUUyC9madR4rBV1mLUGyj6ol3Y=";
+          hash = "sha256-vCGKhUyF2eHJVJapayYoe7ZgVrlWiLkPkdBPpi7SG3U=";
         };
       };
     in
```
