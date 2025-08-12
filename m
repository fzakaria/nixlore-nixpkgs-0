From: "unixpariah" <100892812+unixpariah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sccache: use `finalAttrs` pattern instead of `rec`
Date: Tue, 12 Aug 2025 18:07:07 +0000
Message-ID: <433155.patch.22b7bcb53726@nixpkgs.nixlore.dev>
In-Reply-To: <433155@nixpkgs.nixlore.dev>
References: <433155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433155/commits/22b7bcb53726456d13f92c42f8343cc902467d61
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccache/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 5bec7dd7043b..59ee81490845 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -7,14 +7,14 @@
   distributed ? false,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.10.0";
   pname = "sccache";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "sccache";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-VEDMeRFQKNPS3V6/DhMWxHR7YWsCzAXTzp0lO+COl08=";
   };
 
@@ -40,11 +40,11 @@ rustPlatform.buildRustPackage rec {
     description = "Ccache with Cloud Storage";
     mainProgram = "sccache";
     homepage = "https://github.com/mozilla/sccache";
-    changelog = "https://github.com/mozilla/sccache/releases/tag/v${version}";
+    changelog = "https://github.com/mozilla/sccache/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [
       doronbehar
       figsoda
     ];
     license = lib.licenses.asl20;
   };
-}
+})
