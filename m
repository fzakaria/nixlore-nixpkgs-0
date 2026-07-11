From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherlock: fix build
Date: Sat, 11 Jul 2026 02:03:11 +0000
Message-ID: <540584.patch.691846b598e3@nixpkgs.nixlore.dev>
In-Reply-To: <540584@nixpkgs.nixlore.dev>
References: <540584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540584/commits/691846b598e37342cac6f6235cf5114114a5e365
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sherlock/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
index b8a8afc5c921..bb2db9553e92 100644
--- a/pkgs/by-name/sh/sherlock/package.nix
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -48,6 +48,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     poetry-core
   ];
 
+  pythonRelaxDeps = [
+    "pandas"
+  ];
+
   installPhase = ''
     runHook preInstall
 
