From: "MrQubo" <v06d7irhc@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform: Improve Cargo.lock mismatch error message
Date: Mon, 15 Jun 2026 14:49:10 +0000
Message-ID: <531979.patch.90e0b52d9274@nixpkgs.nixlore.dev>
In-Reply-To: <531979@nixpkgs.nixlore.dev>
References: <531979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531979/commits/90e0b52d92741457dfc6761805a0a4f09f72070c
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 4ba6760a1a23..538457f042cd 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -67,16 +67,17 @@ cargoSetupPostPatchHook() {
       fi
 
       echo
-      echo "ERROR: cargoHash or cargoSha256 is out of date"
+      echo "ERROR: Cargo.lock is not the same as in $cargoDepsCopy"
       echo
-      echo "Cargo.lock is not the same in $cargoDepsCopy"
-      echo
-      echo "To fix the issue:"
-      echo '1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`'
+      echo "Did you update src attribute but forgot to update cargoHash? To fix the issue:"
+      echo '1. Set cargoHash to an empty string: `cargoHash = "";`'
       echo '2. Build the derivation and wait for it to fail with a hash mismatch'
       echo '3. Copy the "got: sha256-..." value back into the cargoHash field'
       echo '   You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";'
       echo
+      echo "Did you use patches attribute when you should have used cargoPatches? To fix the issue:"
+      echo "   Move patches affecting Cargo.lock to cargoPatches"
+      echo
 
       exit 1
     fi
