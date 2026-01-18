From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: 1.8.2 -> 1.8.3
Date: Sun, 18 Jan 2026 22:19:45 +0000
Message-ID: <481446.patch.e0b7c678e33e@nixpkgs.nixlore.dev>
In-Reply-To: <481446@nixpkgs.nixlore.dev>
References: <481446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481446/commits/e0b7c678e33eee80579b9c4721233794d286f7df
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ggml-org/whisper.cpp/compare/v1.8.2...v1.8.3
Changelog: https://github.com/ggml-org/whisper.cpp/releases/tag/v1.8.3
---
 pkgs/by-name/wh/whisper-cpp/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index d7b745d00558..25d1f4e3d5f5 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -74,13 +74,13 @@ let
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
@@ -158,9 +158,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    # Add "whisper-cpp" prefix before every command
-    mv -v "$out/bin/"{quantize,whisper-quantize}
-
     install -v -D -m755 "$src/models/download-ggml-model.sh" "$out/bin/whisper-cpp-download-ggml-model"
 
     wrapProgram "$out/bin/whisper-cpp-download-ggml-model" \
