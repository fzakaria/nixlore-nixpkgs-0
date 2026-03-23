From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPgrxExtension: move env variables into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:29:54 +0000
Message-ID: <502543.patch.0402e4f3b434@nixpkgs.nixlore.dev>
In-Reply-To: <502543@nixpkgs.nixlore.dev>
References: <502543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502543/commits/0402e4f3b43451fea99357e69f9723635da572ed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-pgrx/buildPgrxExtension.nix          | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index 73c7c0d1e350..ecffd2a3f5f5 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -176,9 +176,11 @@ lib.extendMkDerivation {
         runHook postInstall
       '';
 
-      PGRX_PG_SYS_SKIP_BINDING_REWRITE = "1";
-      CARGO_BUILD_INCREMENTAL = "false";
-      RUST_BACKTRACE = "full";
+      env = args.env or { } // {
+        PGRX_PG_SYS_SKIP_BINDING_REWRITE = "1";
+        CARGO_BUILD_INCREMENTAL = "false";
+        RUST_BACKTRACE = "full";
+      };
 
       checkNoDefaultFeatures = true;
       checkFeatures =
