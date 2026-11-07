From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intercept-build,scan-build-py: take script from clang python output
Date: Sat, 07 Nov 2026 16:14:06 +0000
Message-ID: <584554.patch.ca1f4592b725@nixpkgs.nixlore.dev>
In-Reply-To: <584554@nixpkgs.nixlore.dev>
References: <584554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584554/commits/ca1f4592b72576dc69ffb16a9f685f49172a600c
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/in/intercept-build/package.nix | 2 +-
 pkgs/by-name/sc/scan-build-py/package.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intercept-build/package.nix b/pkgs/by-name/in/intercept-build/package.nix
index 8946e0d110f0..4ad483ec9f10 100644
--- a/pkgs/by-name/in/intercept-build/package.nix
+++ b/pkgs/by-name/in/intercept-build/package.nix
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pyproject = false;
 
-  src = clang-unwrapped + "/bin";
+  src = clang-unwrapped.python + "/bin";
 
   dontUnpack = true;
 
diff --git a/pkgs/by-name/sc/scan-build-py/package.nix b/pkgs/by-name/sc/scan-build-py/package.nix
index d898993e1109..8a50f0324239 100644
--- a/pkgs/by-name/sc/scan-build-py/package.nix
+++ b/pkgs/by-name/sc/scan-build-py/package.nix
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pyproject = false;
 
-  src = clang-unwrapped + "/bin";
+  src = clang-unwrapped.python + "/bin";
 
   dontUnpack = true;
 
