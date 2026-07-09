From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeef-with-plugins: move to by-name/
Date: Thu, 09 Jul 2026 20:52:03 +0000
Message-ID: <540105.patch.feb715729938@nixpkgs.nixlore.dev>
In-Reply-To: <540105@nixpkgs.nixlore.dev>
References: <540105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540105/commits/feb715729938376b392efb7cf8a7cad947fce692
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/wrapper.nix  | 20 -------------------
 .../de/deadbeef-with-plugins/package.nix      | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ----
 3 files changed, 20 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/applications/audio/deadbeef/wrapper.nix
 create mode 100644 pkgs/by-name/de/deadbeef-with-plugins/package.nix

diff --git a/pkgs/applications/audio/deadbeef/wrapper.nix b/pkgs/applications/audio/deadbeef/wrapper.nix
deleted file mode 100644
index c5bc3de9541c..000000000000
--- a/pkgs/applications/audio/deadbeef/wrapper.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  symlinkJoin,
-  deadbeef,
-  makeWrapper,
-  plugins,
-}:
-
-symlinkJoin {
-  pname = "deadbeef-with-plugins";
-  inherit (deadbeef) version;
-
-  paths = [ deadbeef ] ++ plugins;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/deadbeef \
-      --set DEADBEEF_PLUGIN_DIR "$out/lib/deadbeef"
-  '';
-}
diff --git a/pkgs/by-name/de/deadbeef-with-plugins/package.nix b/pkgs/by-name/de/deadbeef-with-plugins/package.nix
new file mode 100644
index 000000000000..9dd9a6802b1f
--- /dev/null
+++ b/pkgs/by-name/de/deadbeef-with-plugins/package.nix
@@ -0,0 +1,20 @@
+{
+  symlinkJoin,
+  deadbeef,
+  makeWrapper,
+  plugins ? [ ],
+}:
+
+symlinkJoin {
+  pname = "deadbeef-with-plugins";
+  inherit (deadbeef) version;
+
+  paths = [ deadbeef ] ++ plugins;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/deadbeef \
+      --set DEADBEEF_PLUGIN_DIR "$out/lib/deadbeef"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70e4476e16..5b5017bf3b3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8599,10 +8599,6 @@ with pkgs;
     waveform-seekbar = callPackage ../applications/audio/deadbeef/plugins/waveform-seekbar.nix { };
   };
 
-  deadbeef-with-plugins = callPackage ../applications/audio/deadbeef/wrapper.nix {
-    plugins = [ ];
-  };
-
   inherit (callPackage ../development/tools/devpod { }) devpod devpod-desktop;
 
   djview4 = djview;
