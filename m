From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpackerr: 0.14.5 -> 0.15.2
Date: Wed, 25 Mar 2026 18:53:36 +0000
Message-ID: <503464.patch.2a0164961971@nixpkgs.nixlore.dev>
In-Reply-To: <503464@nixpkgs.nixlore.dev>
References: <503464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503464/commits/2a0164961971ea3985a723f7d96659848db22c17
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Unpackerr/unpackerr/compare/v0.14.5...v0.15.2
Changelogs:
> https://github.com/Unpackerr/unpackerr/releases/tag/v0.15.0
> https://github.com/Unpackerr/unpackerr/releases/tag/v0.15.1
> https://github.com/Unpackerr/unpackerr/releases/tag/v0.15.2
---
 pkgs/by-name/un/unpackerr/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
index 9788280f175f..4086775334c6 100644
--- a/pkgs/by-name/un/unpackerr/package.nix
+++ b/pkgs/by-name/un/unpackerr/package.nix
@@ -6,26 +6,28 @@
 
 buildGoModule (finalAttrs: {
   pname = "unpackerr";
-  version = "0.14.5";
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "davidnewhall";
     repo = "unpackerr";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-uQwpdgV6ksouW9JTuiiuQjxBGOE/ypDW769kNJgWrHw=";
+    sha256 = "sha256-npq0CXsaWaFa6RazQXRKVaqTyK87VhzaF/hd/d952Po=";
   };
 
-  vendorHash = "sha256-wWIw0gNn5tqRq0udzPy/n2OkiIVESpSotOSn2YlBNS4=";
+  vendorHash = "sha256-v0ml1dTIhf79mhlyTrPNhIfg1Yhao27eP0pnI95OvaU=";
 
   ldflags = [
     "-s"
     "-w"
+    "-X golift.io/version.Branch=main"
     "-X golift.io/version.Version=${finalAttrs.version}"
+    "-X golift.io/version.Revision=v${finalAttrs.version}"
   ];
 
   meta = {
     description = "Extracts downloads for Radarr, Sonarr, Lidarr - Deletes extracted files after import";
-    homepage = "https://github.com/davidnewhall/unpackerr";
+    homepage = "https://unpackerr.zip/";
     maintainers = [ ];
     license = lib.licenses.mit;
     mainProgram = "unpackerr";
