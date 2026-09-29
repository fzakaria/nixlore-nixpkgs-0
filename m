From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] gnupg: update freepg patches to source-2.4.9-freepg-1
Date: Tue, 29 Sep 2026 13:30:35 +0000
Message-ID: <568258.patch.c5e897bba50a@nixpkgs.nixlore.dev>
In-Reply-To: <568258@nixpkgs.nixlore.dev>
References: <568258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568258/commits/c5e897bba50a64db40f63241e0eb5d13b0bae6da
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
(cherry picked from commit ff4e29c8ac1c51ca22c5ca8df29753810bebdfaf)
---
 pkgs/tools/security/gnupg/24.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 06a1d0967a8e..0e6270238406 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -86,8 +86,8 @@ stdenv.mkDerivation rec {
   freepgPatches = fetchFromGitLab {
     owner = "freepg";
     repo = "gnupg";
-    tag = "source-2.4.9-freepg";
-    hash = "sha256-wF+iR0OgnU8VI90NlFOXtN5aCRC0YY/X7sPiDXjJm5M=";
+    tag = "source-2.4.9-freepg-1";
+    hash = "sha256-hoSuIrq7Epco1LLlc77tGr/YZdp2w04Eq0rGbBCurWU=";
   };
 
   patches = [
@@ -128,6 +128,15 @@ stdenv.mkDerivation rec {
     "0033-Support-large-RSA-keygen-in-non-batch-mode.patch"
     "0034-gpg-Verify-Text-mode-Signatures-over-binary-Literal-.patch"
     "0039-gpg-Do-not-use-a-default-when-asking-for-another-out.patch"
+    "0040-Add-missing-test-files-to-EXTRA_DIST.patch"
+    "0045-gpg-Fix-edge-case-in-refresh-keys.patch"
+    "0046-gpgsm-Require-a-minimum-tag-length-for-GCM-decryptio.patch"
+    "0047-gpg-Fix-handling-with-no-CRC-armor.patch"
+    "0048-gpg-Fix-armored-input-parsing.patch"
+    "0049-gpg-Fix-armor-parsing-when-no-CRC-is-found.patch"
+    "0050-tpm-Fix-possible-buffer-overflow-in-PKDECRYPT.patch"
+    "0051-agent-Fix-the-regression-in-pkdecrypt-with-TPM-RSA.patch"
+    "0052-dirmngr-Fix-a-call-of-calloc.patch"
   ];
 
   postPatch =
