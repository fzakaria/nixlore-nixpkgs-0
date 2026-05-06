From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] tcprelay: init at 0.1.0
Date: Wed, 06 May 2026 19:36:37 +0000
Message-ID: <517418.patch.c1e12a95055c@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/c1e12a95055c293744014508be95d1ff2b52bec3
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tcprelay/default.nix | 26 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/networking/tcprelay/default.nix

diff --git a/pkgs/tools/networking/tcprelay/default.nix b/pkgs/tools/networking/tcprelay/default.nix
new file mode 100644
index 000000000000..b27367c6c920
--- /dev/null
+++ b/pkgs/tools/networking/tcprelay/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromGitLab
+}:
+
+buildGoModule rec {
+  pname = "tcprelay";
+  version = "0.1.0";
+
+  src = fetchFromGitLab {
+    owner = "overhead";
+    repo = "tcp-relay";
+    rev = "v${version}";
+    hash = "sha256-CzaZycn6Z9wVIQ2GNX7MN8SJt17ANMmh4meeOl1yKMM=";
+  };
+
+  vendorHash = null;
+
+  meta = with lib; {
+    description = "TCP relay written in Go";
+    license = licenses.mit;
+    maintainers = with maintainers; [ shutdaun ];
+    mainProgram = "tcprelay";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 947fcf6bc63e..07cc1eeeeb6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3027,6 +3027,8 @@ with pkgs;
 
   namespaced-openvpn = python3Packages.callPackage ../tools/networking/namespaced-openvpn { };
 
+  tcprelay = callPackage ../tools/networking/tcprelay { };
+
   update-dotdee = with python3Packages; toPythonApplication update-dotdee;
 
   update-nix-fetchgit = haskell.lib.compose.justStaticExecutables haskellPackages.update-nix-fetchgit;
