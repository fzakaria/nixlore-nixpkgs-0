From: "trivaris" <git@trivaris.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] steam-millennium: init at 2.34.0
Date: Wed, 04 Feb 2026 21:13:27 +0000
Message-ID: <487045.patch.d82e9628c850@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045/commits/d82e9628c8501f249a82ff626848dcac0ecc24c5
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-millennium/package.nix | 42 ++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/st/steam-millennium/package.nix

diff --git a/pkgs/by-name/st/steam-millennium/package.nix b/pkgs/by-name/st/steam-millennium/package.nix
new file mode 100644
index 000000000000..331134e33302
--- /dev/null
+++ b/pkgs/by-name/st/steam-millennium/package.nix
@@ -0,0 +1,42 @@
+{
+  runCommand,
+  steam,
+  millennium,
+  ...
+}:
+let
+  millenniumLibraries = libPkgs: [
+    millennium
+    libPkgs.openssl
+  ];
+
+  millenniumEnv = {
+    OPENSSL_CONF = "/dev/null";
+    STEAM_RUNTIME_LOGGER = "0";
+    MILLENNIUM_RUNTIME_PATH = "${millennium}/lib/libmillennium_x86.so";
+  };
+in
+steam.override (prev: {
+  extraEnv = millenniumEnv // (prev.extraEnv or { });
+  extraLibraries =
+    libPkgs:
+    let
+      prevLibs = if prev ? extraLibraries then prev.extraLibraries libPkgs else [ ];
+      millenniumLibs = millenniumLibraries libPkgs;
+    in
+    prevLibs ++ millenniumLibs;
+  extraPkgs = extraPkgs: [
+    millennium.assets
+    millennium.shims
+    millennium.python
+    (runCommand "millennium-libXtst-shim"
+      {
+        meta.priority = 10;
+      }
+      ''
+        mkdir -p $out/lib
+        ln -s ${millennium}/lib/libmillennium_bootstrap_86x.so $out/lib/libXtst.so.6
+      ''
+    )
+  ];
+})
