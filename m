From: "Aaron" <niceboy@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kotonoha: avoid double wrapping
Date: Tue, 01 Sep 2026 05:56:29 +0000
Message-ID: <558686.patch.aeb181732594@nixpkgs.nixlore.dev>
In-Reply-To: <558686@nixpkgs.nixlore.dev>
References: <558686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558686/commits/aeb1817325948635765551d180225b750c5806f4
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/ko/kotonoha/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kotonoha/package.nix b/pkgs/by-name/ko/kotonoha/package.nix
index f4e14cf0d880..3229209899aa 100644
--- a/pkgs/by-name/ko/kotonoha/package.nix
+++ b/pkgs/by-name/ko/kotonoha/package.nix
@@ -69,10 +69,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       "$out/share/man/man1/kotonoha.1"
   '';
 
-  # Python's wrapper is a shell script, so wrapQtAppsHook does not detect it.
+  # Pass Qt's wrapper arguments to Python's generated launcher directly.
+  # This avoids wrapping the same script a second time.
   dontWrapQtApps = true;
-  postFixup = ''
-    wrapQtApp "$out/bin/kotonoha"
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
   pythonImportsCheck = [
