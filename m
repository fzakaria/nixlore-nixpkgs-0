From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metasploit: use structuredAttrs and strictDeps
Date: Thu, 30 Jul 2026 01:03:26 +0000
Message-ID: <547266.patch.911aab1324e8@nixpkgs.nixlore.dev>
In-Reply-To: <547266@nixpkgs.nixlore.dev>
References: <547266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547266/commits/911aab1324e8b8f07f74a5b9e694e2dde6e0e638
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/me/metasploit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/metasploit/package.nix b/pkgs/by-name/me/metasploit/package.nix
index b23412052e58..799354c7837f 100644
--- a/pkgs/by-name/me/metasploit/package.nix
+++ b/pkgs/by-name/me/metasploit/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MPVgETy2JNvCPtnN/aQpBYMMPdHzQHI2dGy65kTZ5Do=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     makeWrapper
   ];
@@ -51,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,share/msf}
+    mkdir -p $out/share/msf
 
     cp -r * $out/share/msf
 
