From: "Zorgosto" <zorgosto@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nym-vpn: make addition of nym-network-defaults version independant
Date: Tue, 29 Sep 2026 20:02:57 +0000
Message-ID: <568366.patch.86eaeca8065d@nixpkgs.nixlore.dev>
In-Reply-To: <568366@nixpkgs.nixlore.dev>
References: <568366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568366/commits/86eaeca8065d5f8885337aac1974ed9d7d28a201
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ny/nym-vpn/package.nix | 32 ++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ny/nym-vpn/package.nix b/pkgs/by-name/ny/nym-vpn/package.nix
index ac7520a12a65..b2e1b74a51bd 100644
--- a/pkgs/by-name/ny/nym-vpn/package.nix
+++ b/pkgs/by-name/ny/nym-vpn/package.nix
@@ -55,12 +55,18 @@ let
     };
 
     postPatch = ''
-      buildScript="$(echo "$cargoDepsCopy"/source-git-*/nym-network-defaults-1.21.4/build.rs)"
-      test -f "$buildScript"
+      shopt -s nullglob
 
-      cat > "$buildScript" <<'EOF'
-      fn main() {}
-      EOF
+      buildScripts=(
+        "$cargoDepsCopy"/source-git-*/nym-network-defaults-*/build.rs
+      )
+
+      if (( ''${#buildScripts[@]} != 1 )); then
+        echo "Expected exactly one nym-network-defaults build.rs" >&2
+        exit 1
+      fi
+
+      printf 'fn main() {}\n' > "''${buildScripts[0]}"
     '';
 
     nativeBuildInputs = [
@@ -127,12 +133,18 @@ let
     ];
 
     postPatch = ''
-      buildScript="$(echo "$cargoDepsCopy"/source-git-*/nym-network-defaults-1.21.4/build.rs)"
-      test -f "$buildScript"
+      shopt -s nullglob
 
-      cat > "$buildScript" <<'EOF'
-      fn main() {}
-      EOF
+      buildScripts=(
+        "$cargoDepsCopy"/source-git-*/nym-network-defaults-*/build.rs
+      )
+
+      if (( ''${#buildScripts[@]} != 1 )); then
+        echo "Expected exactly one nym-network-defaults build.rs" >&2
+        exit 1
+      fi
+
+      printf 'fn main() {}\n' > "''${buildScripts[0]}"
     '';
 
     preBuild = ''
