From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] macaulay2: run engine checks during build
Date: Fri, 02 Oct 2026 21:13:35 +0000
Message-ID: <569586.patch.164ff21b91d4@nixpkgs.nixlore.dev>
In-Reply-To: <569586@nixpkgs.nixlore.dev>
References: <569586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569586/commits/164ff21b91d467f56ce5cd6cbc006cca10af4061
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index dcdbda09fc59..dac4e220278b 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -233,6 +233,14 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix R_LIBS_SITE : ${lib.makeSearchPath "library" rWrapper.recommendedPackages}
   '';
 
+  # run engine tests only
+  checkFlags = [
+    "-C"
+    "Macaulay2/e"
+  ];
+
+  doCheck = true;
+
   installCheckPhase = ''
     runHook preInstallCheck
     $out/bin/M2 --check 1
