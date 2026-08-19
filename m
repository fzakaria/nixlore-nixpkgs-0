From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speechd: add withSystem option
Date: Wed, 19 Aug 2026 20:32:26 +0000
Message-ID: <554459.patch.43c642606d5c@nixpkgs.nixlore.dev>
In-Reply-To: <554459@nixpkgs.nixlore.dev>
References: <554459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554459/commits/43c642606d5c0627911e374612577810c5874b72
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 201cabb27e63..0eba48375440 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -10,12 +10,13 @@
   itstool,
   libtool,
   texinfo,
-  systemdLibs,
   util-linux,
   autoreconfHook,
   glib,
   dotconf,
   libsndfile,
+  withSystemd ? stdenv.hostPlatform.isLinux,
+  systemdLibs,
   withLibao ? true,
   libao,
   withPulse ? false,
@@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     python
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ++ lib.optionals withSystemd [
     systemdLibs
   ]
   ++ lib.optionals withAlsa [
