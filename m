From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/48] conky: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:43 +0000
Message-ID: <573073.patch.8214ef391b89@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/8214ef391b8949146141e34cf40c9432e3187f85
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/conky/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 3c164a706aef..e3eb8c0084e6 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -118,8 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional docsSupport pandoc
   ++ lib.optional (docsSupport || extrasSupport) (
-    # Use buildPackages to work around https://github.com/NixOS/nixpkgs/issues/305858
-    buildPackages.python3.withPackages (ps: [
+    python3.withPackages (ps: [
       ps.jinja2
       ps.pyyaml
     ])
