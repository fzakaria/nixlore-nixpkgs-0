From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pantheon.live-chart: init at 2.0.0
Date: Fri, 10 Oct 2025 14:27:04 +0000
Message-ID: <450691.patch.26d0328abbdd@nixpkgs.nixlore.dev>
In-Reply-To: <450691@nixpkgs.nixlore.dev>
References: <450691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450691/commits/26d0328abbdd414202c0c76337c10a4dca638258
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/default.nix            |  2 +
 .../pantheon/libraries/live-chart/default.nix | 57 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/desktops/pantheon/libraries/live-chart/default.nix

diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index 3d15f9b9f72b..8fec1aa39ad7 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -122,6 +122,8 @@ lib.makeScope pkgs.newScope (
 
     granite7 = callPackage ./libraries/granite/7 { };
 
+    live-chart = callPackage ./libraries/live-chart { };
+
     pantheon-wayland = callPackage ./libraries/pantheon-wayland { };
 
     #### SERVICES
diff --git a/pkgs/desktops/pantheon/libraries/live-chart/default.nix b/pkgs/desktops/pantheon/libraries/live-chart/default.nix
new file mode 100644
index 000000000000..ba3a390f71f9
--- /dev/null
+++ b/pkgs/desktops/pantheon/libraries/live-chart/default.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  xvfb-run,
+  gtk4,
+  libgee,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "live-chart";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "elementary";
+    repo = "live-chart";
+    tag = finalAttrs.version;
+    hash = "sha256-X/wdmKw381Fkjcvj7k2AmA/nXWKFFNx5KDNxeWEiqzs=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    xvfb-run
+  ];
+
+  buildInputs = [
+    gtk4
+    libgee
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Real-time charting library for Vala and GTK4 based on Cairo";
+    homepage = "https://github.com/elementary/live-chart";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.pantheon ];
+    platforms = lib.platforms.linux;
+  };
+})
