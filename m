From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qt6Packages: add aliases for dropped packages
Date: Sat, 07 Feb 2026 04:48:33 +0000
Message-ID: <487841.patch.f43a2aaf79c1@nixpkgs.nixlore.dev>
In-Reply-To: <487841@nixpkgs.nixlore.dev>
References: <487841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487841/commits/f43a2aaf79c12b2028d29a77b9519e86f0e94cd8
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt6-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index bd2aff231250..b2cacadea0fa 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -147,5 +147,15 @@ makeScopeWithSplicing' {
 
       wayqt = callPackage ../development/libraries/wayqt { };
     }
+    // lib.optionalAttrs config.allowAliases {
+      qwlroots = throw ''
+        'qt6Packages.qwlroots' has been removed because it has been merged into treeland upstream.
+        The upstream no longer provides it as a standalone development library.
+      ''; # Added 2025-02-07
+      waylib = throw ''
+        'qt6Packages.waylib' has been removed because it has been merged into treeland upstream.
+        The upstream no longer provides it as a standalone development library.
+      ''; # Added 2025-02-07
+    }
   );
 }
