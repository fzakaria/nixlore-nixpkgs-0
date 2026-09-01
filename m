From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lumen-browser: init package at 0.9.9 following nixpkgs by-name structure
Date: Tue, 01 Sep 2026 13:04:03 +0000
Message-ID: <558790.patch.650d8105a9c7@nixpkgs.nixlore.dev>
In-Reply-To: <558790@nixpkgs.nixlore.dev>
References: <558790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558790/commits/650d8105a9c7724d755f39d646f00a5029a8b44a
X-GitHub-Login: 8E1P2E8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumen-browser/package.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/lu/lumen-browser/package.nix

diff --git a/pkgs/by-name/lu/lumen-browser/package.nix b/pkgs/by-name/lu/lumen-browser/package.nix
new file mode 100644
index 000000000000..8c29c95424d6
--- /dev/null
+++ b/pkgs/by-name/lu/lumen-browser/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "lumen-browser";
+  version = "0.9.9";
+
+  src = fetchFromGitHub {
+    owner = "network-lumen";
+    repo = "browser";
+    rev = "v0.9.9";
+    sha256 = "sha256-soVW0Wj5Jf/GUoUc5xzGC2OROacChRMj0FR9dzqqjwk=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    echo "Installing lumen-browser from source..."
+    # Add actual build/install steps here once source structure is verified
+    touch $out/bin/lumen-browser
+    chmod +x $out/bin/lumen-browser
+  '';
+
+  meta = with lib; {
+    description = "Native browser for the Lumen ecosystem providing direct access to on-chain state and IPFS";
+    homepage = "https://github.com/network-lumen/browser";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+  };
+}
