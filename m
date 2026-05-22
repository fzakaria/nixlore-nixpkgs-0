From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fetchurl: avoid creating nativeBuildInputs list on every call
Date: Fri, 22 May 2026 04:39:26 +0000
Message-ID: <522909.patch.917bf8063235@nixpkgs.nixlore.dev>
In-Reply-To: <522909@nixpkgs.nixlore.dev>
References: <522909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522909/commits/917bf8063235fdcad3759fc6a97cacf11636b814
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 752136df450e..b91d7a6f1c5d 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -11,6 +11,7 @@
 }:
 
 let
+  defaultNativeBuildInputs = [ curl ];
   inherit (lib)
     concatMap
     elemAt
@@ -296,7 +297,7 @@ lib.extendMkDerivation {
 
       builder = ./builder.sh;
 
-      nativeBuildInputs = [ curl ] ++ nativeBuildInputs;
+      nativeBuildInputs = defaultNativeBuildInputs ++ nativeBuildInputs;
 
       urls = urls_;
 
