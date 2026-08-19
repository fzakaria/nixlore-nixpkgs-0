From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] speechd: replace systemd dependency with systemdLibs
Date: Wed, 19 Aug 2026 20:32:25 +0000
Message-ID: <554459.patch.3f3752455411@nixpkgs.nixlore.dev>
In-Reply-To: <554459@nixpkgs.nixlore.dev>
References: <554459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554459/commits/3f3752455411f7a2f48168cee213012bad2ee222
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index e63b5db36d92..201cabb27e63 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -10,7 +10,7 @@
   itstool,
   libtool,
   texinfo,
-  systemdMinimal,
+  systemdLibs,
   util-linux,
   autoreconfHook,
   glib,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     python
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    systemdMinimal # libsystemd
+    systemdLibs
   ]
   ++ lib.optionals withAlsa [
     alsa-lib
