From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] freebsd.xf86-video-scfb: init
Date: Sun, 07 Dec 2025 05:39:12 +0000
Message-ID: <468621.patch.ed5da60e4172@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/ed5da60e4172f5b6f4f9b7186349515e3e3645f2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/xf86-video-scfb.nix       | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix b/pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix
new file mode 100644
index 000000000000..976d6547c2d4
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/xf86-video-scfb.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchFromGitHub, xorg, pkg-config }:
+stdenv.mkDerivation rec {
+  pname = "xf86-video-scfb";
+  version = "0.0.7";
+  src = fetchFromGitHub {
+    owner = "rayddteam";
+    repo = pname;
+    rev = version;
+    hash = "sha256-hYBGnk/lpVOrl05tN6kXxEft6QktU5432wgZ8a+WdZc=";
+  };
+
+  postPatch = ''
+    sed -E -i -e "/xf86DisableRandR/d" src/scfb_driver.c
+  '';
+
+  buildInputs = [ xorg.xorgserver ];
+  nativeBuildInputs = [ pkg-config ];
+}
