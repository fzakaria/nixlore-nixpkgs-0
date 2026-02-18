From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/44] i3blocks-gaps: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:12 +0000
Message-ID: <491803.patch.5800b6947f88@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/5800b6947f888b4091dfe3a26c608e691099e894
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/blocks-gaps.nix        | 84 -------------------
 pkgs/by-name/i3/i3blocks-gaps/package.nix     | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 84 insertions(+), 86 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/blocks-gaps.nix
 create mode 100644 pkgs/by-name/i3/i3blocks-gaps/package.nix

diff --git a/pkgs/applications/window-managers/i3/blocks-gaps.nix b/pkgs/applications/window-managers/i3/blocks-gaps.nix
deleted file mode 100644
index 347242655347..000000000000
--- a/pkgs/applications/window-managers/i3/blocks-gaps.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  stdenv,
-  perl,
-  makeWrapper,
-  iproute2,
-  acpi,
-  sysstat,
-  alsa-utils,
-  scripts ? [
-    "bandwidth"
-    "battery"
-    "cpu_usage"
-    "disk"
-    "iface"
-    "load_average"
-    "memory"
-    "volume"
-    "wifi"
-  ],
-}:
-
-let
-  perlscripts = [
-    "battery"
-    "cpu_usage"
-    "openvpn"
-    "temperature"
-  ];
-  contains_any = l1: l2: 0 < lib.length (lib.intersectLists l1 l2);
-
-in
-stdenv.mkDerivation rec {
-  pname = "i3blocks-gaps";
-  version = "1.4";
-
-  src = fetchFromGitHub {
-    owner = "Airblader";
-    repo = "i3blocks-gaps";
-    rev = "4cfdf93c75f729a2c96d471004d31734e923812f";
-    sha256 = "0v9307ij8xzwdaxay3r75sd2cp453s3qb6q7dy9fks2p6wwqpazi";
-  };
-
-  makeFlags = [ "all" ];
-  installFlags = [
-    "PREFIX=\${out}"
-    "VERSION=${version}"
-  ];
-
-  buildInputs = lib.optional (contains_any scripts perlscripts) perl;
-  nativeBuildInputs = [ makeWrapper ];
-
-  postFixup =
-    lib.optionalString (lib.elem "bandwidth" scripts) ''
-      wrapProgram $out/libexec/i3blocks/bandwidth \
-        --prefix PATH : ${lib.makeBinPath [ iproute2 ]}
-    ''
-    + lib.optionalString (lib.elem "battery" scripts) ''
-      wrapProgram $out/libexec/i3blocks/battery \
-        --prefix PATH : ${lib.makeBinPath [ acpi ]}
-    ''
-    + lib.optionalString (lib.elem "cpu_usage" scripts) ''
-      wrapProgram $out/libexec/i3blocks/cpu_usage \
-        --prefix PATH : ${lib.makeBinPath [ sysstat ]}
-    ''
-    + lib.optionalString (lib.elem "iface" scripts) ''
-      wrapProgram $out/libexec/i3blocks/iface \
-        --prefix PATH : ${lib.makeBinPath [ iproute2 ]}
-    ''
-    + lib.optionalString (lib.elem "volume" scripts) ''
-      wrapProgram $out/libexec/i3blocks/volume \
-        --prefix PATH : ${lib.makeBinPath [ alsa-utils ]}
-    '';
-
-  meta = {
-    description = "Flexible scheduler for your i3bar blocks -- this is a fork to use with i3-gaps";
-    mainProgram = "i3blocks";
-    homepage = "https://github.com/Airblader/i3blocks-gaps";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ carlsverre ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3blocks-gaps/package.nix b/pkgs/by-name/i3/i3blocks-gaps/package.nix
new file mode 100644
index 000000000000..347242655347
--- /dev/null
+++ b/pkgs/by-name/i3/i3blocks-gaps/package.nix
@@ -0,0 +1,84 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  perl,
+  makeWrapper,
+  iproute2,
+  acpi,
+  sysstat,
+  alsa-utils,
+  scripts ? [
+    "bandwidth"
+    "battery"
+    "cpu_usage"
+    "disk"
+    "iface"
+    "load_average"
+    "memory"
+    "volume"
+    "wifi"
+  ],
+}:
+
+let
+  perlscripts = [
+    "battery"
+    "cpu_usage"
+    "openvpn"
+    "temperature"
+  ];
+  contains_any = l1: l2: 0 < lib.length (lib.intersectLists l1 l2);
+
+in
+stdenv.mkDerivation rec {
+  pname = "i3blocks-gaps";
+  version = "1.4";
+
+  src = fetchFromGitHub {
+    owner = "Airblader";
+    repo = "i3blocks-gaps";
+    rev = "4cfdf93c75f729a2c96d471004d31734e923812f";
+    sha256 = "0v9307ij8xzwdaxay3r75sd2cp453s3qb6q7dy9fks2p6wwqpazi";
+  };
+
+  makeFlags = [ "all" ];
+  installFlags = [
+    "PREFIX=\${out}"
+    "VERSION=${version}"
+  ];
+
+  buildInputs = lib.optional (contains_any scripts perlscripts) perl;
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup =
+    lib.optionalString (lib.elem "bandwidth" scripts) ''
+      wrapProgram $out/libexec/i3blocks/bandwidth \
+        --prefix PATH : ${lib.makeBinPath [ iproute2 ]}
+    ''
+    + lib.optionalString (lib.elem "battery" scripts) ''
+      wrapProgram $out/libexec/i3blocks/battery \
+        --prefix PATH : ${lib.makeBinPath [ acpi ]}
+    ''
+    + lib.optionalString (lib.elem "cpu_usage" scripts) ''
+      wrapProgram $out/libexec/i3blocks/cpu_usage \
+        --prefix PATH : ${lib.makeBinPath [ sysstat ]}
+    ''
+    + lib.optionalString (lib.elem "iface" scripts) ''
+      wrapProgram $out/libexec/i3blocks/iface \
+        --prefix PATH : ${lib.makeBinPath [ iproute2 ]}
+    ''
+    + lib.optionalString (lib.elem "volume" scripts) ''
+      wrapProgram $out/libexec/i3blocks/volume \
+        --prefix PATH : ${lib.makeBinPath [ alsa-utils ]}
+    '';
+
+  meta = {
+    description = "Flexible scheduler for your i3bar blocks -- this is a fork to use with i3-gaps";
+    mainProgram = "i3blocks";
+    homepage = "https://github.com/Airblader/i3blocks-gaps";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ carlsverre ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fc53566faea..59cf0da47f4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3blocks-gaps = callPackage ../applications/window-managers/i3/blocks-gaps.nix { };
-
   i3ipc-glib = callPackage ../applications/window-managers/i3/i3ipc-glib.nix { };
 
   i3lock-blur = callPackage ../applications/window-managers/i3/lock-blur.nix { };
