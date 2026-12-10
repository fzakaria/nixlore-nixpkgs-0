From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] kdePackages.dragon-media-backend: init at 0.90.1
Date: Thu, 10 Dec 2026 17:36:18 +0000
Message-ID: <600436.patch.2dbe230e50ad@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/2dbe230e50ad2470dbdff3a8d5f448186bbf75a6
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../kde/misc/dragon-media-backend/default.nix | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/kde/misc/dragon-media-backend/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 2b7d55a76741..ba2851b01f41 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -70,6 +70,7 @@ let
 
         alpaka = self.callPackage ./misc/alpaka { };
         cxx-rust-cssparser = self.callPackage ./misc/cxx-rust-cssparser { };
+        dragon-media-backend = self.callPackage ./misc/dragon-media-backend { };
         glaxnimate = self.callPackage ./misc/glaxnimate { };
         kdiagram = self.callPackage ./misc/kdiagram { };
         kdevelop-pg-qt = self.callPackage ./misc/kdevelop-pg-qt { };
diff --git a/pkgs/kde/misc/dragon-media-backend/default.nix b/pkgs/kde/misc/dragon-media-backend/default.nix
new file mode 100644
index 000000000000..5ab912e1fc67
--- /dev/null
+++ b/pkgs/kde/misc/dragon-media-backend/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchurl,
+  pkg-config,
+  ffmpeg,
+  kissfftFloat,
+  libcdio,
+  libpulseaudio,
+  pipewire,
+  sdl3,
+}:
+mkKdeDerivation rec {
+  pname = "dragon-media-backend";
+  version = "0.90.1";
+
+  src = fetchurl {
+    url = "mirror://kde/unstable/dragon-media-backend/dragon-media-backend-${version}.tar.xz";
+    hash = "sha256-rM7IOynQpVz09w3hvDKz19h2/nbAM/2pSjdukYHC2aM=";
+  };
+
+  extraNativeBuildInputs = [
+    pkg-config
+  ];
+
+  extraBuildInputs = [
+    ffmpeg
+    kissfftFloat
+    libcdio
+    libpulseaudio
+    pipewire
+    sdl3
+  ];
+
+  meta.license = with lib.licenses; [
+    bsd3
+    cc-by-40
+    cc-by-sa-40
+    cc0
+    lgpl21Only
+    lgpl3Only
+    mit
+  ];
+}
