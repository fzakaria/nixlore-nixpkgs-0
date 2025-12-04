From: "chn" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: disable CPU dispatching when micro architecture is set
Date: Thu, 04 Dec 2025 15:00:26 +0000
Message-ID: <467843.patch.35a47a2411f7@nixpkgs.nixlore.dev>
In-Reply-To: <467843@nixpkgs.nixlore.dev>
References: <467843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467843/commits/35a47a2411f78657d96c23ade554a83cf0cf6439
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ceb36eb09bbbae0363fbb0df300f0d9b8c92e489)
---
 pkgs/by-name/ct/ctranslate2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index f97a6e1e4658..e98c1b789195 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -72,6 +72,9 @@ stdenv'.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeBool "WITH_ACCELERATE" true)
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.gcc.arch or null != null) [
+    (lib.cmakeBool "ENABLE_CPU_DISPATCH" false)
   ];
 
   buildInputs =
