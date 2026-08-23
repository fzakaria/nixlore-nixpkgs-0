From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] naabu: add nix-update-script
Date: Sun, 23 Aug 2026 08:41:45 +0000
Message-ID: <555677.patch.8f6f9cfdb8c8@nixpkgs.nixlore.dev>
In-Reply-To: <555677@nixpkgs.nixlore.dev>
References: <555677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555677/commits/8f6f9cfdb8c8096496537f33ae1c2f8ba5261082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naabu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/naabu/package.nix b/pkgs/by-name/na/naabu/package.nix
index 50dcb2de3ce9..b6b928f77cb5 100644
--- a/pkgs/by-name/na/naabu/package.nix
+++ b/pkgs/by-name/na/naabu/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   libpcap,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -31,6 +32,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "-version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fast SYN/CONNECT port scanner";
     longDescription = ''
