From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbedit: preserve code signature by stripping APFS stream files
Date: Wed, 09 Sep 2026 09:41:12 +0000
Message-ID: <561545.patch.e0f2e41d20dc@nixpkgs.nixlore.dev>
In-Reply-To: <561545@nixpkgs.nixlore.dev>
References: <561545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561545/commits/e0f2e41d20dc71fb5dd620f4c45bc4912f3d49ae
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve vendor code signature by removing APFS alternate data streams
extracted by 7zz during unpackPhase.

Assisted-by: Gemini 3.8 Flash <gemini@google.com>
---
 pkgs/by-name/bb/bbedit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bb/bbedit/package.nix b/pkgs/by-name/bb/bbedit/package.nix
index cadb3f5b0522..862e48b717f8 100644
--- a/pkgs/by-name/bb/bbedit/package.nix
+++ b/pkgs/by-name/bb/bbedit/package.nix
@@ -18,6 +18,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ _7zz ];
 
+  # 7zz extracts APFS alternate data streams as separate files, breaking the seal
+  postUnpack = ''
+    find . -name "*:com.apple.*" -delete
+  '';
+
   installPhase = ''
     runHook preInstall
 
