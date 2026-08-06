From: "Lana Black" <lana@illuminati.industries>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karton: init at unstable-2026-08-04
Date: Thu, 06 Aug 2026 23:11:38 +0000
Message-ID: <550033.patch.175de6c19055@nixpkgs.nixlore.dev>
In-Reply-To: <550033@nixpkgs.nixlore.dev>
References: <550033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550033/commits/175de6c1905519e86436647d5b4287039b43df50
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix             |  1 +
 pkgs/kde/misc/karton/default.nix | 27 +++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/kde/misc/karton/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 217405da9e33..8ef78090c3ba 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -70,6 +70,7 @@ let
         alpaka = self.callPackage ./misc/alpaka { };
         cxx-rust-cssparser = self.callPackage ./misc/cxx-rust-cssparser { };
         glaxnimate = self.callPackage ./misc/glaxnimate { };
+        karton = self.callPackage ./misc/karton { };
         kdiagram = self.callPackage ./misc/kdiagram { };
         kdevelop-pg-qt = self.callPackage ./misc/kdevelop-pg-qt { };
         kdsoap-ws-discovery-client = self.callPackage ./misc/kdsoap-ws-discovery-client { };
diff --git a/pkgs/kde/misc/karton/default.nix b/pkgs/kde/misc/karton/default.nix
new file mode 100644
index 000000000000..db703bff0a77
--- /dev/null
+++ b/pkgs/kde/misc/karton/default.nix
@@ -0,0 +1,27 @@
+{ mkKdeDerivation, lib, fetchFromGitLab, libvirt, spice, libosinfo, pkg-config
+, qtmultimedia, kirigami-addons
+, spice-gtk, spice-protocol }:
+
+mkKdeDerivation {
+  pname = "karton";
+  version = "unstable-2026-08-04";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "system";
+    repo = "karton";
+    rev = "bd0e933af452ee4fe11b697c7a0d337fb6a24254";
+    hash = "sha256-238qKEzhePfX/GG9WWsy7Qd+Y5SGTXxTt4AGVJCqDjU=";
+  };
+
+  extraBuildInputs = [
+    libvirt libosinfo
+    qtmultimedia kirigami-addons
+    spice spice-gtk spice-protocol
+  ];
+
+  extraNativeBuildInputs = [ pkg-config ];
+
+  meta.mainProgram = "karton";
+  meta.license = lib.licenses.gpl3Plus;
+}
