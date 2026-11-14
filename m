From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] obs-source-switcher: 0.4.3 -> 0.4.4
Date: Sat, 14 Nov 2026 05:39:10 +0000
Message-ID: <587974.patch.b80c49441ab3@nixpkgs.nixlore.dev>
In-Reply-To: <587974@nixpkgs.nixlore.dev>
References: <587974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587974/commits/b80c49441ab3dd14a531472319bf37ee49fd6c2a
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-source-switcher.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
index 94be04736f23..c9466dc528f4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
@@ -6,15 +6,15 @@
   obs-studio,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-source-switcher";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-source-switcher";
-    rev = "b229f40faceb0bb39cea41ce0ce2f2f236c0cbd1";
-    hash = "sha256-5io2uMvPdHQAWFDqLyXLC6nxTEjkrk8v4v8XwGsPF7U=";
+    tag = finalAttrs.version;
+    hash = "sha256-XLeDFyb75gipHakYPMa3hRjlSF/20Tq+Dks3qw9c6iA=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -34,4 +34,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     inherit (obs-studio.meta) platforms;
   };
-}
+})
