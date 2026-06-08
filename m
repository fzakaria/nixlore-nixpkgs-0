From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stats: move a post-fixup comment
Date: Mon, 08 Jun 2026 10:58:54 +0000
Message-ID: <529479.patch.2fc727013861@nixpkgs.nixlore.dev>
In-Reply-To: <529479@nixpkgs.nixlore.dev>
References: <529479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529479/commits/2fc7270138619914819dbdeb7696c8b1367b4501
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 0da129d80fcb..4df7b9d1ab34 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -333,9 +333,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # Stats is an app bundle with nested frameworks, so sign the bundle to generate
+  # sealed resources instead of signing only the Mach-O files.
   postFixup = ''
-    # Stats is an app bundle with nested frameworks, so sign the bundle to
-    # generate sealed resources instead of signing only the Mach-O files
     ${lib.getExe rcodesign} sign "$out/Applications/Stats.app"
   '';
 
