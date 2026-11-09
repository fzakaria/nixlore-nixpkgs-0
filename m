From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sedutil: fix build with automake 1.19
Date: Mon, 09 Nov 2026 16:41:33 +0000
Message-ID: <585563.patch.d1f537351fff@nixpkgs.nixlore.dev>
In-Reply-To: <585563@nixpkgs.nixlore.dev>
References: <585563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585563/commits/d1f537351fffdcae189309796b981753a83cc8ef
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/se/sedutil/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/sedutil/package.nix b/pkgs/by-name/se/sedutil/package.nix
index c348c7dad06a..d2ba29f9dc85 100644
--- a/pkgs/by-name/se/sedutil/package.nix
+++ b/pkgs/by-name/se/sedutil/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs .
+    substituteInPlace configure.ac \
+      --replace-fail "AM_INIT_AUTOMAKE([-Wall -Werror])" "AM_INIT_AUTOMAKE([-Wall])"
   '';
 
   nativeBuildInputs = [ autoreconfHook ];
