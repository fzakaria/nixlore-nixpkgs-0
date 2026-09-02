From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse: 8.1.0 -> 8.2.2
Date: Wed, 02 Sep 2026 17:27:17 +0000
Message-ID: <559216.patch.1b3e1e8e6fb9@nixpkgs.nixlore.dev>
In-Reply-To: <559216@nixpkgs.nixlore.dev>
References: <559216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559216/commits/1b3e1e8e6fb99b2aa966e87449cd4187487b1fb2
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autoupdate bot has been unable to update to new versions because the sqlite
patch could not apply cleanly. This change updates the patch.
---
 pkgs/by-name/li/lighthouse/package.nix             |  6 +++---
 pkgs/by-name/li/lighthouse/use-system-sqlite.patch | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/lighthouse/package.nix b/pkgs/by-name/li/lighthouse/package.nix
index 5076dd0d6fa3..99e28a4da9ea 100644
--- a/pkgs/by-name/li/lighthouse/package.nix
+++ b/pkgs/by-name/li/lighthouse/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lighthouse";
-  version = "8.1.3";
+  version = "8.2.2";
 
   # lighthouse/common/deposit_contract/build.rs, `TAG`
   depositContractSpecVersion = "0.12.1";
@@ -28,14 +28,14 @@ rustPlatform.buildRustPackage rec {
     owner = "sigp";
     repo = "lighthouse";
     tag = "v${version}";
-    hash = "sha256-TXJT9ZFgf3B5K44sWVaUpEGM+sZim2mBA5w3eAuoVds=";
+    hash = "sha256-Eb4C6uBJmrb7NOwSDp+Fxkuw7fGcPrtuU8DLGxd2cCM=";
   };
 
   patches = [
     ./use-system-sqlite.patch
   ];
 
-  cargoHash = "sha256-T40R4LfdM5V2PAgkOWayId6xUm2FlGJrefqXgPTDzvM=";
+  cargoHash = "sha256-5lSDbwL1+x91yI8YjgXrkZ2C1CwiaoJjrnGcylFbArs=";
 
   buildFeatures = [
     "gnosis"
diff --git a/pkgs/by-name/li/lighthouse/use-system-sqlite.patch b/pkgs/by-name/li/lighthouse/use-system-sqlite.patch
index 4e4bfded7054..3c606c73abc1 100644
--- a/pkgs/by-name/li/lighthouse/use-system-sqlite.patch
+++ b/pkgs/by-name/li/lighthouse/use-system-sqlite.patch
@@ -1,13 +1,13 @@
 diff --git a/Cargo.toml b/Cargo.toml
-index aac26e060..d10c34a40 100644
+index 3400d59..62acf89 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -228,7 +228,7 @@ reqwest = { version = "0.12", default-features = false, features = [
- ] }
+@@ -204,7 +204,7 @@ regex = "1"
+ reqwest = { version = "0.12", default-features = false, features = ["blocking", "json", "stream", "rustls-tls"] }
  ring = "0.17"
  rpds = "0.11"
--rusqlite = { version = "0.28", features = ["bundled"] }
-+rusqlite = { version = "0.28" }
+-rusqlite = { version = "0.38", features = ["bundled"] }
++rusqlite = { version = "0.38" }
  rust_eth_kzg = "0.9"
  safe_arith = "0.1"
  sensitive_url = { version = "0.1", features = ["serde"] }
