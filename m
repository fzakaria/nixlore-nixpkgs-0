From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proxify: add nix-update-script
Date: Sun, 23 Aug 2026 12:43:18 +0000
Message-ID: <555731.patch.cae010589188@nixpkgs.nixlore.dev>
In-Reply-To: <555731@nixpkgs.nixlore.dev>
References: <555731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555731/commits/cae010589188d10480046a3fd855a7f6d10b3ba8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxify/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/proxify/package.nix b/pkgs/by-name/pr/proxify/package.nix
index a0fa2f00683c..a091d5aed680 100644
--- a/pkgs/by-name/pr/proxify/package.nix
+++ b/pkgs/by-name/pr/proxify/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -32,6 +33,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Proxy tool for HTTP/HTTPS traffic capture";
     longDescription = ''
