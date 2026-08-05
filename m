From: "Leo" <cheerleaderleo@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomarkdoc: update Go 1.26 command golden
Date: Wed, 05 Aug 2026 02:50:28 +0000
Message-ID: <549377.patch.060a1f8b8af6@nixpkgs.nixlore.dev>
In-Reply-To: <549377@nixpkgs.nixlore.dev>
References: <549377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549377/commits/060a1f8b8af68af858be896715c5dfc540522235
X-GitHub-Login: teamleaderleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Thinking)
---
 pkgs/by-name/go/gomarkdoc/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gomarkdoc/package.nix b/pkgs/by-name/go/gomarkdoc/package.nix
index 149e1cf1908f..53f4eef322e8 100644
--- a/pkgs/by-name/go/gomarkdoc/package.nix
+++ b/pkgs/by-name/go/gomarkdoc/package.nix
@@ -21,10 +21,12 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-gCuYqk9agH86wfGd7k6QwLUiG3Mv6TrEd9tdyj8AYPs=";
 
-  # Tests call gomarkdoc's main() directly, which reads GOFLAGS from the
-  # environment. nixpkgs sets GOFLAGS=-mod=vendor, but gomarkdoc's own flag
-  # parser only accepts -tags, so -mod triggers "flag provided but not defined".
-  doCheck = false;
+  # Go 1.26 resolves this field reference while generating the command golden.
+  postPatch = ''
+    substituteInPlace testData/docs/README.md \
+      --replace-fail 'GetField gets \[\*AnotherStruct.Field\].' \
+      'GetField gets [\\\*AnotherStruct.Field](<#AnotherStruct>).'
+  '';
 
   ldflags = [
     "-s"
