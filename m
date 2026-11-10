From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paru: 2.1.0-unstable-2026-01-09 -> 2.2.0
Date: Tue, 10 Nov 2026 22:36:53 +0000
Message-ID: <586441.patch.dac18da859a6@nixpkgs.nixlore.dev>
In-Reply-To: <586441@nixpkgs.nixlore.dev>
References: <586441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586441/commits/dac18da859a625c6dd216d57b8c6e53264d98d56
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paru/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/paru/package.nix b/pkgs/by-name/pa/paru/package.nix
index a26dee18b3f5..11389b8aea45 100644
--- a/pkgs/by-name/pa/paru/package.nix
+++ b/pkgs/by-name/pa/paru/package.nix
@@ -12,16 +12,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "paru";
-  version = "2.1.0-unstable-2026-01-09";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "Morganamilo";
     repo = "paru";
-    rev = "9ac3578807a87858651e81a02586ceb947686e7c";
-    hash = "sha256-TJbhxVnP5UhlCmwxKjXq/XaqPGtzHoN5S+lizm3Bmvs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0V8v0Er+8Hs9HjnLsTfzkmQ7pYxw/2rMtN78MK6piMg=";
   };
 
-  cargoHash = "sha256-Shp/2jQtO3pulT2gmsAcsEVPpv76nbEiGol+kYD7kr8=";
+  cargoHash = "sha256-BecGagGsapbvnYuX+arSKwgIxzVXU+CGWoy+YMyA8VU=";
+
+  postPatch = ''
+    substituteInPlace tests/startup.rs \
+      --replace-fail "/bin/cat" "cat"
+  '';
 
   nativeBuildInputs = [
     gettext
