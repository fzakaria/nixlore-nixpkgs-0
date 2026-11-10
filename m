From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzdb: fix build with GCC 16
Date: Tue, 10 Nov 2026 14:22:02 +0000
Message-ID: <586138.patch.6ee0599cf21f@nixpkgs.nixlore.dev>
In-Reply-To: <586138@nixpkgs.nixlore.dev>
References: <586138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586138/commits/6ee0599cf21f9936c0c47081f9711715949e94bf
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzdb/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libzdb/package.nix b/pkgs/by-name/li/libzdb/package.nix
index 55388d71388a..361854cd3466 100644
--- a/pkgs/by-name/li/libzdb/package.nix
+++ b/pkgs/by-name/li/libzdb/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = "sh ./bootstrap";
 
+  configureFlags = [ "ac_cv_cxx_compile_cxx20=yes" ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
