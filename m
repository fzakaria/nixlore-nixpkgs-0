From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: Update FreePG patch comments
Date: Thu, 28 Aug 2025 13:16:17 +0000
Message-ID: <437909.patch.ac8430e5b12b@nixpkgs.nixlore.dev>
In-Reply-To: <437909@nixpkgs.nixlore.dev>
References: <437909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437909/commits/ac8430e5b12b48e1c450b9393081532e0dd97323
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/24.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 446ec69617f1..0012e2f9c595 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -76,7 +76,13 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals withTpm2Tss [ tpm2-tss ];
 
-  # Maintained by Andrew Gallapher, who's involved with GPG in multiple ways: https://andrewg.com/
+  # FreePG (https://freepg.org) is a set of commonly-used patches for GnuPG that
+  # have not been merged upstream. It is used by Arch Linux, Debian, Fedora and
+  # NixOS, and is maintained by Andrew Gallagher.
+  #
+  # The main purpose of including these patches in Nixpkgs is to maintain
+  # compatibility with OpenPGP.
+  #
   freepgPatches = fetchFromGitLab {
     domain = "gitlab.com";
     owner = "freepg";
