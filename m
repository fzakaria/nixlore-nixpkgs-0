From: "Ross Nomann" <rossnomann@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeef: disable swift in libdispatch build input
Date: Wed, 15 Jul 2026 03:38:53 +0000
Message-ID: <542054.patch.3cdd216f5ad5@nixpkgs.nixlore.dev>
In-Reply-To: <542054@nixpkgs.nixlore.dev>
References: <542054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542054/commits/3cdd216f5ad50205ade99a78b05a54ea5b2651c3
X-GitHub-Login: rossnomann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deadbeef/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deadbeef/package.nix b/pkgs/by-name/de/deadbeef/package.nix
index bd5af326d7c2..919017ab9d6b 100644
--- a/pkgs/by-name/de/deadbeef/package.nix
+++ b/pkgs/by-name/de/deadbeef/package.nix
@@ -77,7 +77,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     jansson
-    swift-corelibs-libdispatch
+    (swift-corelibs-libdispatch.override { useSwift = false; })
     gtk3
     gsettings-desktop-schemas
   ]
