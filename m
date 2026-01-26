From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gccStdenv: include apple-sdk
Date: Mon, 26 Jan 2026 02:40:43 +0000
Message-ID: <483850.patch.b5598aa7da8e@nixpkgs.nixlore.dev>
In-Reply-To: <483850@nixpkgs.nixlore.dev>
References: <483850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483850/commits/b5598aa7da8e7307204b20e219615dc920413d23
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, builds using this stdenv on darwin fail during configure, with
`config.log` showing `ld: library not found for -liconv`
---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30ece001b78b..c9d8c6fe2613 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4157,7 +4157,10 @@ with pkgs;
         allowedRequisites = null;
         # Remove libcxx/libcxxabi, and add clang for AS if on darwin (it uses
         # clang's internal assembler).
-        extraBuildInputs = lib.optional stdenv.hostPlatform.isDarwin clang.cc;
+        extraBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+          clang.cc
+          apple-sdk
+        ];
       };
 
   gcc13Stdenv = overrideCC gccStdenv buildPackages.gcc13;
