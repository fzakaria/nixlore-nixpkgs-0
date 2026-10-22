From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eddie: use cacert bundle instead of vendored CA file
Date: Thu, 22 Oct 2026 03:26:06 +0000
Message-ID: <577169.patch.c718cc0920a5@nixpkgs.nixlore.dev>
In-Reply-To: <577169@nixpkgs.nixlore.dev>
References: <577169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577169/commits/c718cc0920a5e8feffc655e66375a4fe53f01a2c
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eddie/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ed/eddie/package.nix b/pkgs/by-name/ed/eddie/package.nix
index f4ad11d0d898..90b978c27633 100644
--- a/pkgs/by-name/ed/eddie/package.nix
+++ b/pkgs/by-name/ed/eddie/package.nix
@@ -19,6 +19,8 @@
 
   libayatana-indicator,
 
+  cacert,
+
   mono,
 
   versionCheckHook,
@@ -83,6 +85,7 @@ buildDotnetModule (finalAttrs: {
 
   postPatch = ''
     patchShebangs src
+    ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt resources/cacert.pem
   '';
 
   postBuild = ''
