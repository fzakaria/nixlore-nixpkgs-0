From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/61] darwin.removefile: drop workaround for older Clang versions
Date: Tue, 30 Sep 2025 01:45:08 +0000
Message-ID: <447364.patch.8010c610db66@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/8010c610db660c8e607fc09348c80711b497ac6b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/removefile/package.nix    | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/removefile/package.nix b/pkgs/os-specific/darwin/apple-source-releases/removefile/package.nix
index ab9f28605b5a..24cd68ead681 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/removefile/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/removefile/package.nix
@@ -39,13 +39,6 @@ mkAppleDerivation {
 
   xcodeHash = "sha256-pE92mVI0KTHOVKBA4T5R1rHy5//uipOimas7DaTVe0U=";
 
-  postPatch = ''
-    # Disable experimental bounds safety stuff that’s not available in LLVM 16.
-    substituteInPlace removefile.h \
-      --replace-fail '__ptrcheck_abi_assume_single()' "" \
-      --replace-fail '__unsafe_indexable' ""
-  '';
-
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
   meta.description = "Darwin file removing library";
