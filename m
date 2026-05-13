From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive: allow setting `meta.mainProgram` of drv as param of `build-texlive-package.nix`
Date: Wed, 13 May 2026 11:19:17 +0000
Message-ID: <519754.patch.fda0ecccffd2@nixpkgs.nixlore.dev>
In-Reply-To: <519754@nixpkgs.nixlore.dev>
References: <519754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519754/commits/fda0ecccffd2f7a8cb6e6dfc9d74a6df5d2669e6
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index 11c77e487548..bda645c350b7 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -82,6 +82,9 @@ let
   }
   // lib.optionalAttrs hasCatalogue {
     homepage = "https://ctan.org/pkg/${catalogue}";
+  }
+  // lib.optionalAttrs (args ? mainProgram) {
+    inherit (args) mainProgram;
   };
 
   hasBinfiles = args ? binfiles && args.binfiles != [ ];
