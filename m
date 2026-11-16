From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tcb: enable structuredAttrs
Date: Mon, 16 Nov 2026 13:11:17 +0000
Message-ID: <589006.patch.6e1261cf69fd@nixpkgs.nixlore.dev>
In-Reply-To: <589006@nixpkgs.nixlore.dev>
References: <589006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589006/commits/6e1261cf69fdb65bc8c5da837c6244ea96c6d024
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makeFlags is now a proper array, so we don't need makeFlagsArray anymore.
---
 pkgs/by-name/tc/tcb/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcb/package.nix b/pkgs/by-name/tc/tcb/package.nix
index a86c5727cfcc..5fcccf212fef 100644
--- a/pkgs/by-name/tc/tcb/package.nix
+++ b/pkgs/by-name/tc/tcb/package.nix
@@ -43,9 +43,11 @@ stdenv.mkDerivation {
       --replace "INCLUDEDIR = \$(PREFIX)/include" "INCLUDEDIR = $dev/include"
 
     # Override default 'CC=gcc'
-    makeFlagsArray+=("CC=$CC")
+    makeFlags+=("CC=$CC")
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Alternative password shadowing scheme";
     longDescription = ''
