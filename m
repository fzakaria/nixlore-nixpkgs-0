From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3status-rust: Move to by-name
Date: Tue, 29 Jul 2025 19:05:31 +0000
Message-ID: <429439.patch.d521cb1e161f@nixpkgs.nixlore.dev>
In-Reply-To: <429439@nixpkgs.nixlore.dev>
References: <429439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429439/commits/d521cb1e161f8bd5222e154ad296bbce468025a1
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/status-rust.nix        | 91 -------------------
 pkgs/by-name/i3/i3status-rust/package.nix     | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 91 insertions(+), 93 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/status-rust.nix
 create mode 100644 pkgs/by-name/i3/i3status-rust/package.nix

diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
deleted file mode 100644
index 9e0040faad70..000000000000
--- a/pkgs/applications/window-managers/i3/status-rust.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  makeWrapper,
-  dbus,
-  libpulseaudio,
-  notmuch,
-  openssl,
-  ethtool,
-  lm_sensors,
-  iw,
-  iproute2,
-  pipewire,
-  withICUCalendar ? false,
-  withPipewire ? true,
-  withNotmuch ? false,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "i3status-rust";
-  version = "0.34.0";
-
-  src = fetchFromGitHub {
-    owner = "greshake";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-E0HGF7oyffBWUT61fQZ+tjwDi7q9IhtV6DiF8TGeVsU=";
-  };
-
-  cargoHash = "sha256-S6GdPntLC0351GaPmirxVsngOtbcWaPNkzax0yZNNb4=";
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ]
-  ++ (lib.optionals withPipewire [ rustPlatform.bindgenHook ]);
-
-  buildInputs = [
-    dbus
-    libpulseaudio
-    openssl
-    lm_sensors
-  ]
-  ++ (lib.optionals withPipewire [ pipewire ])
-  ++ (lib.optionals withNotmuch [ notmuch ]);
-
-  buildFeatures = [
-    "maildir"
-    "pulseaudio"
-  ]
-  ++ (lib.optionals withICUCalendar [ "icu_calendar" ])
-  ++ (lib.optionals withPipewire [ "pipewire" ])
-  ++ (lib.optionals withNotmuch [ "notmuch" ]);
-
-  prePatch = ''
-    substituteInPlace src/util.rs \
-      --replace "/usr/share/i3status-rust" "$out/share"
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share
-    cp -R examples files/* $out/share
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/i3status-rs --prefix PATH : ${
-      lib.makeBinPath [
-        iproute2
-        ethtool
-        iw
-      ]
-    }
-  '';
-
-  # Currently no tests are implemented, so we avoid building the package twice
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Very resource-friendly and feature-rich replacement for i3status";
-    homepage = "https://github.com/greshake/i3status-rust";
-    license = licenses.gpl3Only;
-    mainProgram = "i3status-rs";
-    maintainers = with maintainers; [
-      backuitist
-      globin
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3status-rust/package.nix b/pkgs/by-name/i3/i3status-rust/package.nix
new file mode 100644
index 000000000000..9e0040faad70
--- /dev/null
+++ b/pkgs/by-name/i3/i3status-rust/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  dbus,
+  libpulseaudio,
+  notmuch,
+  openssl,
+  ethtool,
+  lm_sensors,
+  iw,
+  iproute2,
+  pipewire,
+  withICUCalendar ? false,
+  withPipewire ? true,
+  withNotmuch ? false,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "i3status-rust";
+  version = "0.34.0";
+
+  src = fetchFromGitHub {
+    owner = "greshake";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-E0HGF7oyffBWUT61fQZ+tjwDi7q9IhtV6DiF8TGeVsU=";
+  };
+
+  cargoHash = "sha256-S6GdPntLC0351GaPmirxVsngOtbcWaPNkzax0yZNNb4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ]
+  ++ (lib.optionals withPipewire [ rustPlatform.bindgenHook ]);
+
+  buildInputs = [
+    dbus
+    libpulseaudio
+    openssl
+    lm_sensors
+  ]
+  ++ (lib.optionals withPipewire [ pipewire ])
+  ++ (lib.optionals withNotmuch [ notmuch ]);
+
+  buildFeatures = [
+    "maildir"
+    "pulseaudio"
+  ]
+  ++ (lib.optionals withICUCalendar [ "icu_calendar" ])
+  ++ (lib.optionals withPipewire [ "pipewire" ])
+  ++ (lib.optionals withNotmuch [ "notmuch" ]);
+
+  prePatch = ''
+    substituteInPlace src/util.rs \
+      --replace "/usr/share/i3status-rust" "$out/share"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -R examples files/* $out/share
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/i3status-rs --prefix PATH : ${
+      lib.makeBinPath [
+        iproute2
+        ethtool
+        iw
+      ]
+    }
+  '';
+
+  # Currently no tests are implemented, so we avoid building the package twice
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Very resource-friendly and feature-rich replacement for i3status";
+    homepage = "https://github.com/greshake/i3status-rust";
+    license = licenses.gpl3Only;
+    mainProgram = "i3status-rs";
+    maintainers = with maintainers; [
+      backuitist
+      globin
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5062eb74a5fb..fd8239c33786 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12582,8 +12582,6 @@ with pkgs;
 
   i3status = callPackage ../applications/window-managers/i3/status.nix { };
 
-  i3status-rust = callPackage ../applications/window-managers/i3/status-rust.nix { };
-
   i3wsr = callPackage ../applications/window-managers/i3/wsr.nix { };
 
   i3-wk-switch = callPackage ../applications/window-managers/i3/wk-switch.nix { };
