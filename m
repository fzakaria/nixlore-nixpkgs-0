From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djot-js: run tests
Date: Fri, 14 Nov 2025 14:02:07 +0000
Message-ID: <461590.patch.d10d09b7cd9a@nixpkgs.nixlore.dev>
In-Reply-To: <461590@nixpkgs.nixlore.dev>
References: <461590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461590/commits/d10d09b7cd9ad4d2dc1b5260e83c049814f26f70
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djot-js/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/dj/djot-js/package.nix b/pkgs/by-name/dj/djot-js/package.nix
index dd93707fbf41..4b50ba6d0e05 100644
--- a/pkgs/by-name/dj/djot-js/package.nix
+++ b/pkgs/by-name/dj/djot-js/package.nix
@@ -22,6 +22,16 @@ buildNpmPackage rec {
     installShellFiles
   ];
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    npm run test
+
+    runHook postCheck
+  '';
+
   postInstall = ''
     installManPage doc/djot.1
   '';
