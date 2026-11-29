From: "Lonny Wong" <lonnywong@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trzsz-ssh: 0.1.27 -> 0.1.28
Date: Sun, 29 Nov 2026 07:32:25 +0000
Message-ID: <594925.patch.59346d522038@nixpkgs.nixlore.dev>
In-Reply-To: <594925@nixpkgs.nixlore.dev>
References: <594925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594925/commits/59346d5220382a4a9c72ba22bc3b0d5cfe2d68c6
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trzsz-ssh/package.nix | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
index a684f8c62445..7468e2cf31a0 100644
--- a/pkgs/by-name/tr/trzsz-ssh/package.nix
+++ b/pkgs/by-name/tr/trzsz-ssh/package.nix
@@ -8,31 +8,24 @@
 
 buildGoModule (finalAttrs: {
   pname = "trzsz-ssh";
-  version = "0.1.27";
+  version = "0.1.28";
 
   src = fetchFromGitHub {
     owner = "trzsz";
     repo = "trzsz-ssh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wiObvHGSJdf8qXO1u7PvLdaQ1cvkLAgmQoGkw3hUMkQ=";
+    hash = "sha256-P4xVb0LTluIPwDckl+IZpEQkra/2Jy7GheX6vlSuFTs=";
   };
 
-  vendorHash = "sha256-C6Trg2DURrHE+cYF7BewVWONOh3soEKkbnN4JjYbC48=";
+  vendorHash = "sha256-UFM3mkRLni0lDM/XGap8aOIIV1V8fYVVyQ4Au8zFPPs=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  checkFlags =
-    let
-      skippedTests = [
-        # Failing test - Expected output is a table in plain text, but got ANSI color codes for the table's border
-        # Reported upstream: https://github.com/trzsz/trzsz-ssh/issues/277
-        "TestTableExample"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+  # Allow tests to bind to localhost in the Darwin sandbox
+  __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
     versionCheckHook
@@ -41,11 +34,11 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "SSH client designed as a drop-in replacement for the openssh client";
-    homepage = "https://github.com/trzsz/trzsz-ssh";
+    description = "Highly OpenSSH-compatible client with extended features";
+    homepage = "https://trzsz.github.io/tssh";
     changelog = "https://github.com/trzsz/trzsz-ssh/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ wineee ];
-    mainProgram = "trzsz-ssh";
+    mainProgram = "tssh";
   };
 })
