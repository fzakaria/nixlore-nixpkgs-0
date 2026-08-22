From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clamav: replace systemd dependency with systemdLibs
Date: Sat, 22 Aug 2026 14:32:58 +0000
Message-ID: <555414.patch.4c156b49485f@nixpkgs.nixlore.dev>
In-Reply-To: <555414@nixpkgs.nixlore.dev>
References: <555414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555414/commits/4c156b49485fee26c53c16c254ae0f2cd5da3259
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clamav/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clamav/package.nix b/pkgs/by-name/cl/clamav/package.nix
index 9966d9f1f6b2..5c8f6481ea2f 100644
--- a/pkgs/by-name/cl/clamav/package.nix
+++ b/pkgs/by-name/cl/clamav/package.nix
@@ -14,7 +14,7 @@
   libmilter,
   pcre2,
   libmspack,
-  systemd,
+  systemdLibs,
   json_c,
   check,
   rustc,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     json_c
     check
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux systemd;
+  ++ lib.optional stdenv.hostPlatform.isLinux systemdLibs;
 
   cmakeFlags = [
     "-DSYSTEMD_UNIT_DIR=${placeholder "out"}/lib/systemd"
