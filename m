From: "b521f771d8991e6f1d8e65ae05a8d783" <kiwi-uncurled-salt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/41] added gobjc
Date: Thu, 21 Aug 2025 11:31:11 +0000
Message-ID: <435551.patch.b767ecef7649@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/b767ecef7649b8ea785e14ad5be4a832e77f0872
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobjc/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/go/gobjc/package.nix

diff --git a/pkgs/by-name/go/gobjc/package.nix b/pkgs/by-name/go/gobjc/package.nix
new file mode 100644
index 000000000000..f5ff985d04a3
--- /dev/null
+++ b/pkgs/by-name/go/gobjc/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc.cc.override {
+    name = "gobjc";
+    langCC = true;
+    langC = true;
+    langObjCpp = true;
+    langObjC = true;
+  }
+)
\ No newline at end of file
