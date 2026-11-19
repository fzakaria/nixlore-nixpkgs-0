From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qtwebengine: distrust eMudhra certificates
Date: Thu, 19 Nov 2026 16:47:07 +0000
Message-ID: <590522.patch.350ab4a07b01@nixpkgs.nixlore.dev>
In-Reply-To: <590522@nixpkgs.nixlore.dev>
References: <590522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590522/commits/350ab4a07b011b3a045b4127cb8063d79d1c41f8
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtwebengine/default.nix          | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index f44f46171300..38e4b6384cc9 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -119,6 +119,21 @@ qtModule {
     ./gn-object-sorted.patch
 
     ./split-prefix.patch
+
+    # Distrust eMudhra certificates
+    (fetchpatch2 {
+      url = "https://github.com/qt/qtwebengine-chromium/commit/b7849cb032f0c5f760454da257f405cef85ffa7e.patch";
+      stripLen = 1;
+      extraPrefix = "src/3rdparty/";
+      hash = "sha256-lFoIMflwVOtJBpqaDA4jawtB1Hm0lCHA3UCz6I1MWJM=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/qt/qtwebengine-chromium/commit/dfe972d1d0a64f68e06954d7b4023700fff8c4b5.patch";
+      stripLen = 1;
+      extraPrefix = "src/3rdparty/";
+      hash = "sha256-VTReNHbULVy6205f8PprIpXtPrjIG6Gh8nyIsaZdBxY=";
+    })
+
   ];
 
   postPatch = ''
