From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: 1.8.2 -> 1.8.3
Date: Mon, 19 Jan 2026 08:11:49 +0000
Message-ID: <481570.patch.4dc98aa8b964@nixpkgs.nixlore.dev>
In-Reply-To: <481570@nixpkgs.nixlore.dev>
References: <481570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481570/commits/4dc98aa8b96465010f243b72ea9a742938a493c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ggml-org/whisper.cpp/compare/v1.8.2...v1.8.3
Changelog: https://github.com/ggml-org/whisper.cpp/releases/tag/v1.8.3
(cherry picked from commit e0b7c678e33eee80579b9c4721233794d286f7df)
---
 pkgs/by-name/wh/whisper-cpp/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index e54b0c4f5bd8..598eae47cad4 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -70,13 +70,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "whisper-cpp";
-  version = "1.8.2";
+  version = "1.8.3";
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "whisper.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OU5mDnLZHmtdSEN5u0syJcU91L+NCO45f9eG6OsgFfU=";
+    hash = "sha256-TeS1lGKEzkHOoBemy/tMGtIsy0iouj9DTYIgTjUNcQk=";
   };
 
   # The upstream download script tries to download the models to the
@@ -149,9 +149,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    # Add "whisper-cpp" prefix before every command
-    mv -v "$out/bin/"{quantize,whisper-quantize}
-
     install -v -D -m755 "$src/models/download-ggml-model.sh" "$out/bin/whisper-cpp-download-ggml-model"
 
     wrapProgram "$out/bin/whisper-cpp-download-ggml-model" \
