From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] goshs: fix CVE-2026-66063 and CVE-2026-66064
Date: Fri, 31 Jul 2026 18:22:46 +0000
Message-ID: <547861.patch.d5cebb7d79e6@nixpkgs.nixlore.dev>
In-Reply-To: <547861@nixpkgs.nixlore.dev>
References: <547861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547861/commits/d5cebb7d79e6dfff99b1d8b860cba9165b77fa9e
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fixes for authorization bypasses caused by trailing slashes and multipart upload path traversal.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit e55b1ddf6b4b685949a6fc83fa08823ef28523c9)
---
 pkgs/by-name/go/goshs/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
index 91afbd817644..83bddf313789 100644
--- a/pkgs/by-name/go/goshs/package.nix
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch2,
   versionCheckHook,
 }:
 
@@ -19,6 +20,15 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-yKNJHs6A7Du9NvGOpwaDmABz6SBMPVzJNoQb7W32IfA=";
 
+  patches = [
+    # Remove when updating to 2.1.5 or later.
+    (fetchpatch2 {
+      name = "CVE-2026-66063+CVE-2026-66064.patch";
+      url = "https://github.com/goshs-labs/goshs/commit/f3ef599e409151d1380866e47de8b1afb0bb54fa.patch?full_index=1";
+      hash = "sha256-fIKeqWKraaLcocp7aaWE58ffkA1/2NVwR7KMmJfXL5g=";
+    })
+  ];
+
   ldflags = [ "-s" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
