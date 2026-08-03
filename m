From: "SeqBra" <ignorethis@ally.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libportal: remove redundant qt6.9 patch
Date: Mon, 03 Aug 2026 20:12:02 +0000
Message-ID: <548917.patch.112c699255f3@nixpkgs.nixlore.dev>
In-Reply-To: <548917@nixpkgs.nixlore.dev>
References: <548917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548917/commits/112c699255f3cfc6530d3d230b8269c60b02ee18
X-GitHub-Login: SeqBra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libportal/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
index 5e1d076af6b8..9cacc251bd08 100644
--- a/pkgs/by-name/li/libportal/package.nix
+++ b/pkgs/by-name/li/libportal/package.nix
@@ -69,15 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtbase
   ];
 
-  patches = [
-    # See https://github.com/flatpak/libportal/pull/200
-    (fetchpatch2 {
-      name = "libportal-fix-qt6.9-private-api-usage.patch";
-      url = "https://github.com/flatpak/libportal/commit/796053d2eebe4532aad6bd3fd80cdf3b197806ec.patch?full_index=1";
-      hash = "sha256-TPIKKnZCcp/bmmsaNlDxAsKLTBe6BKPCTOutLjXPCHQ=";
-    })
-  ];
-
   mesonFlags = [
     (lib.mesonEnable "backend-gtk3" (variant == "gtk3"))
     (lib.mesonEnable "backend-gtk4" (variant == "gtk4"))
