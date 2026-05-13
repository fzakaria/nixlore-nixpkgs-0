From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yacas: fix build with jsoncpp 1.9.7
Date: Wed, 13 May 2026 15:08:04 +0000
Message-ID: <519820.patch.6870f80bb0a7@nixpkgs.nixlore.dev>
In-Reply-To: <519820@nixpkgs.nixlore.dev>
References: <519820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519820/commits/6870f80bb0a75abca79fabe98aa76d0d9844b4a1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yacas/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ya/yacas/package.nix b/pkgs/by-name/ya/yacas/package.nix
index 51914b99cceb..4be4eb5aee79 100644
--- a/pkgs/by-name/ya/yacas/package.nix
+++ b/pkgs/by-name/ya/yacas/package.nix
@@ -46,6 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
       sha256 = "sha256-aPO5T8iYNkGtF8j12YxNJyUPJJPKrXje1DmfCPt317A=";
     })
   ];
+  # jsoncpp 1.9.7 rejects std::sub_match in Json::Value::operator[].
+  postPatch = ''
+    substituteInPlace cyacas/yacas-kernel/src/yacas_kernel.cpp \
+      --replace-fail 'content_data[m[2]] = base64_encode(img);' \
+                     'content_data[m[2].str()] = base64_encode(img);'
+  '';
   preCheck = ''
     patchShebangs ../tests/test-yacas
   '';
