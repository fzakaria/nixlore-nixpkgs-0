From: "Olivier Nicole" <olivier@chnik.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocamlPackages.{vscoq,vsrocq}-language-server: use yojson 3.0.0
Date: Thu, 25 Jun 2026 10:46:49 +0000
Message-ID: <535238.patch.4fe36bc26de6@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238/commits/4fe36bc26de66f9c8cb9299a710bdfacd4b59e17
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the ppx_yojson_conv_lib.override { yojson = yojson_2; } workaround
now that lsp and jsonrpc build against yojson 3.0.0 directly.

Assisted-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 .../rocq-modules/vscoq-language-server/default.nix            | 4 +---
 .../rocq-modules/vsrocq-language-server/default.nix           | 4 +---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocq-modules/vscoq-language-server/default.nix b/pkgs/development/rocq-modules/vscoq-language-server/default.nix
index af1106de9f03..e20c956507bb 100644
--- a/pkgs/development/rocq-modules/vscoq-language-server/default.nix
+++ b/pkgs/development/rocq-modules/vscoq-language-server/default.nix
@@ -67,9 +67,7 @@ ocamlPackages.buildDunePackage {
     ppx_deriving
     ppx_import
     sexplib
-    (ppx_yojson_conv.override {
-      ppx_yojson_conv_lib = ppx_yojson_conv_lib.override { yojson = yojson_2; };
-    })
+    ppx_yojson_conv
     lsp
     sel
     ppx_optcomp
diff --git a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
index b65295d03b47..8818677795b6 100644
--- a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
+++ b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
@@ -58,9 +58,7 @@ ocamlPackages.buildDunePackage {
     ppx_deriving
     ppx_import
     sexplib
-    (ppx_yojson_conv.override {
-      ppx_yojson_conv_lib = ppx_yojson_conv_lib.override { yojson = yojson_2; };
-    })
+    ppx_yojson_conv
     lsp
     sel
     ppx_optcomp
