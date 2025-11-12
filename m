From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alpaca: fix integrated terminal
Date: Wed, 12 Nov 2025 01:56:52 +0000
Message-ID: <460830.patch.50afa26caac1@nixpkgs.nixlore.dev>
In-Reply-To: <460830@nixpkgs.nixlore.dev>
References: <460830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460830/commits/50afa26caac1a2bcedcb6c5b785ab71ff932f4fc
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 2b9f22054ea4..508f03ffc0a0 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -21,6 +21,8 @@
   webkitgtk_6_0,
   pipewire,
   glib-networking,
+  bash,
+  fetchpatch,
 }:
 
 let
@@ -42,6 +44,19 @@ pythonPackages.buildPythonApplication rec {
     hash = "sha256-X3kITzZBcpN3kYDiT2PTu9UvuWQ/XSq3tVYYMa1btnY=";
   };
 
+  # TODO: remove in the next release
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/Jeffser/Alpaca/pull/1043.patch";
+      hash = "sha256-y0NiT0FvyB/fKvi+5E0hSzDs1Ds2ydqRO1My83bnmYY=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace src/widgets/activities/terminal.py \
+      --replace-fail "['bash', '-c', ';\n'.join(self.prepare_script())]," "['${bash}/bin/bash', '-c', ';\n'.join(self.prepare_script())],"
+  '';
+
   nativeBuildInputs = [
     appstream
     meson
