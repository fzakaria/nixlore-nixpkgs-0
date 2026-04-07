From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] import-npm-lock: fix build with structuredAttrs
Date: Tue, 07 Apr 2026 03:45:02 +0000
Message-ID: <507470.patch.b68eb306fc20@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/b68eb306fc20e0713e3e07d1437a4566daf534ec
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/import-npm-lock/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index 22cf37e0e1bb..11686b2ae88e 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -158,15 +158,15 @@ lib.fix (self: {
       {
         inherit pname version;
 
-        package = toFile (toJSON packageJSON');
-        packageLock = toFile (toJSON packageLock');
+        package = toJSON packageJSON';
+        packageLock = toJSON packageLock';
 
         __structuredAttrs = true;
       }
       ''
         mkdir $out
-        cp "${package}" > $out/package.json
-        cp "${packageLock}" > $out/package-lock.json
+        printf "%s" "$package" > $out/package.json
+        printf "%s" "$packageLock" > $out/package-lock.json
       '';
 
   # Build node modules from package.json & package-lock.json
