From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qview: gate kimagesformats dependency to supported platforms
Date: Wed, 04 Mar 2026 05:21:56 +0000
Message-ID: <496482.patch.3935f99ce7bc@nixpkgs.nixlore.dev>
In-Reply-To: <496482@nixpkgs.nixlore.dev>
References: <496482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496482/commits/3935f99ce7bcdbaa10ba2d4dcddb426773a81132
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qv/qview/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/qv/qview/package.nix b/pkgs/by-name/qv/qview/package.nix
index 58b7f1c92e74..a1f7667762cd 100644
--- a/pkgs/by-name/qv/qview/package.nix
+++ b/pkgs/by-name/qv/qview/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qttools
     qt6.qtimageformats
     qt6.qtsvg
+  ]
+  ++ lib.optional (lib.elem stdenv.hostPlatform.system kdePackages.kimageformats.meta.platforms) [
+    # Not supported on all platforms, e.g. Darwin.
     kdePackages.kimageformats
   ];
 
