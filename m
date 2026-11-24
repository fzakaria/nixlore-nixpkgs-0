From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hwloc: fix version information
Date: Tue, 24 Nov 2026 13:14:46 +0000
Message-ID: <592563.patch.81d49a98d514@nixpkgs.nixlore.dev>
In-Reply-To: <592563@nixpkgs.nixlore.dev>
References: <592563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592563/commits/81d49a98d51431de04efb1afb50e2f178e7dc4c7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwloc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hw/hwloc/package.nix b/pkgs/by-name/hw/hwloc/package.nix
index 5e9bd276399a..74d05dc9ee54 100644
--- a/pkgs/by-name/hw/hwloc/package.nix
+++ b/pkgs/by-name/hw/hwloc/package.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--localstatedir=/var"
   ];
 
+  # Although we use a tagged version upstream has rc/alpha tags set.
+  # This fixes the contents of hwloc.pc
+  postPatch = ''
+    sed -i -e 's/greek=.*/greek=/' -e 's/snapshot=1/snapshot=0/' VERSION
+  '';
+
   # XXX: libx11 is not directly needed, but needed as a propagated dep of Cairo.
   nativeBuildInputs = [
     autoreconfHook
