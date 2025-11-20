From: "jaanonim" <mat8mro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chuffed: init at 0.13.2
Date: Thu, 20 Nov 2025 20:09:53 +0000
Message-ID: <463547.patch.2a4cf2bdd13c@nixpkgs.nixlore.dev>
In-Reply-To: <463547@nixpkgs.nixlore.dev>
References: <463547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463547/commits/2a4cf2bdd13c16d5901923530c8f1ad60b5eef42
X-GitHub-Login: jaanonim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chuffed/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ch/chuffed/package.nix

diff --git a/pkgs/by-name/ch/chuffed/package.nix b/pkgs/by-name/ch/chuffed/package.nix
new file mode 100644
index 000000000000..bfa411a1e8fd
--- /dev/null
+++ b/pkgs/by-name/ch/chuffed/package.nix
@@ -0,0 +1,28 @@
+{
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chuffed";
+  version = "0.13.2";
+
+  src = fetchFromGitHub {
+    owner = "chuffed";
+    repo = "chuffed";
+    tag = finalAttrs.version;
+    hash = "sha256-D4HEcCDcJi05AL9suc7Twtf/wjpwBkLEeumGY3nNi5g=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://github.com/chuffed/chuffed";
+    description = "The Chuffed CP solver";
+    longDescription = "Chuffed is a state of the art lazy clause solver designed from the ground up with lazy clause generation in mind.";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jaanonim ];
+    platforms = lib.platforms.all;
+  };
+})
