From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libdvdnav: add gst-plugins-bad to passthru.tests
Date: Tue, 20 Oct 2026 00:52:51 +0000
Message-ID: <576174.patch.b68a099b75f0@nixpkgs.nixlore.dev>
In-Reply-To: <576174@nixpkgs.nixlore.dev>
References: <576174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576174/commits/b68a099b75f0247ed489e44499f86df1c2a772d6
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdnav/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libdvdnav/package.nix b/pkgs/by-name/li/libdvdnav/package.nix
index 9be7f2b94670..12a5597b7afb 100644
--- a/pkgs/by-name/li/libdvdnav/package.nix
+++ b/pkgs/by-name/li/libdvdnav/package.nix
@@ -9,6 +9,10 @@
   meson,
   ninja,
   libdvdread,
+
+  # for passthru.tests
+  gst_all_1,
+  vlc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     tests = {
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      inherit (gst_all_1) gst-plugins-bad;
     };
   };
 
