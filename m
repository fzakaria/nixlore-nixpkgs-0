From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] converged-security-suite: reduce checkPhase log spam
Date: Sun, 15 Nov 2026 09:45:24 +0000
Message-ID: <588522.patch.f5ed4054163a@nixpkgs.nixlore.dev>
In-Reply-To: <588522@nixpkgs.nixlore.dev>
References: <588522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588522/commits/f5ed4054163a345d69392e6f95589e7e5b61d0a4
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/converged-security-suite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/converged-security-suite/package.nix b/pkgs/by-name/co/converged-security-suite/package.nix
index a7a6e92b0ce5..1900157649ba 100644
--- a/pkgs/by-name/co/converged-security-suite/package.nix
+++ b/pkgs/by-name/co/converged-security-suite/package.nix
@@ -34,9 +34,9 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  checkPhase = ''
-    go test -v ./pkg/...
-  '';
+  checkFlags = [
+    "./pkg/..."
+  ];
 
   meta = {
     homepage = "https://github.com/9elements/converged-security-suite";
