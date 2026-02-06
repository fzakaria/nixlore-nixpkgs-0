From: "Scott Cowe" <scott.t.cowe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add scottcowe
Date: Fri, 06 Feb 2026 12:45:57 +0000
Message-ID: <487611.patch.cdda405add59@nixpkgs.nixlore.dev>
In-Reply-To: <487611@nixpkgs.nixlore.dev>
References: <487611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487611/commits/cdda405add59e3ce7eed57d7203885f5298fae20
X-GitHub-Login: ScottCowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 +++++
 pkgs/by-name/it/itm-decode/package.nix | 16 +++++++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3c60e66f9aa1..955a9b3a8b81 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23758,6 +23758,11 @@
     githubId = 11320;
     name = "Sergiu Ivanov";
   };
+  scottcowe = {
+    name = "Scott McAinsh";
+    github = "ScottCowe";
+    githubId = 62939710;
+  };
   scottstephens = {
     email = "stephens.js@gmail.com";
     github = "scottstephens";
diff --git a/pkgs/by-name/it/itm-decode/package.nix b/pkgs/by-name/it/itm-decode/package.nix
index ab16a0e84888..86af51b6dfbd 100644
--- a/pkgs/by-name/it/itm-decode/package.nix
+++ b/pkgs/by-name/it/itm-decode/package.nix
@@ -12,10 +12,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rtic-scope";
     repo = "itm";
     rev = "v${finalAttrs.version}";
-    hash = lib.fakeHash;
+    hash = "sha256-VYRTh3ClQ1JeKfkEmE63NzMbr22wP9sKQurwkRZiVZI=";
   };
 
-  cargoHash = lib.fakeHash;
+  cargoLock = {
+    lockFile = ./Cargo.lock;
+    outputHashes = {
+      "cortex-m-0.7.4" = "sha256-EqXHntEgAO5qiWOidcy44u0Jo3aSH9oW2H91xf18yLc=";
+      "nix-0.23.1" = "sha256-X7Sza6Rw2GQoGk6MIJmJqoZFp4oIkZmNhS82V4I28O4=";
+    };
+  };
+
+  postPatch = ''
+    ln -s ${./Cargo.lock} Cargo.lock
+  '';
 
   meta = {
     description = "A tool to parse and dump ARM [ITM] packets";
@@ -24,6 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
       asl20
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ scottcowe ];
   };
 })
