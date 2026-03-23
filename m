From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] webkitgtk_6_0: Fix build with enableExperimental
Date: Mon, 23 Mar 2026 15:53:04 +0000
Message-ID: <502692.patch.0d254a25ceda@nixpkgs.nixlore.dev>
In-Reply-To: <502692@nixpkgs.nixlore.dev>
References: <502692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502692/commits/0d254a25ceda0589934c5038a88034d1310aec67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See Nixpkgs issue 504443.

(cherry picked from commit 0f67464c3acd0b6129361c5d40c9b324ae2cd00f)
---
 pkgs/development/libraries/webkitgtk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 6aa49bb5f815..86af53264ea7 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -52,6 +52,7 @@
   libintl,
   lcms2,
   libmanette,
+  librice,
   geoclue2,
   flite,
   fontconfig,
@@ -197,6 +198,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableExperimental [
     # For ENABLE_WEB_RTC
     openssl
+    librice
     # For ENABLE_WEBXR
     openxr-loader
   ]
