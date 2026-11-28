From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: modernize
Date: Sat, 28 Nov 2026 22:23:45 +0000
Message-ID: <594750.patch.4c7a5e6abe16@nixpkgs.nixlore.dev>
In-Reply-To: <594750@nixpkgs.nixlore.dev>
References: <594750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594750/commits/4c7a5e6abe1667f6573c47208d824bd7fe8a01e6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wh/whisper-cpp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index c3e870295177..68b4a952242c 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -72,6 +72,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "whisper-cpp";
   version = "1.9.5";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "whisper.cpp";
@@ -151,6 +154,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       use the `whisper-cpp-download-ggml-model` binary from this package.
     '';
     homepage = "https://github.com/ggerganov/whisper.cpp";
+    changelog = "https://github.com/ggml-org/whisper.cpp/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     mainProgram = "whisper-cli";
     platforms = lib.platforms.all;
