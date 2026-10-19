From: "Kaleb Elwert" <belak@coded.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gotools: enable tests
Date: Mon, 19 Oct 2026 21:13:58 +0000
Message-ID: <576125.patch.179a72f07960@nixpkgs.nixlore.dev>
In-Reply-To: <576125@nixpkgs.nixlore.dev>
References: <576125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576125/commits/179a72f07960ae583e9f22f37ab77547f1428e42
X-GitHub-Login: belak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotools/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
index 70a6b9930d64..b142a9dda19b 100644
--- a/pkgs/by-name/go/gotools/package.nix
+++ b/pkgs/by-name/go/gotools/package.nix
@@ -19,19 +19,31 @@ buildGoModule (finalAttrs: {
     hash = "sha256-F9DyZAZdrKCrCIB6FZP0KrOwPNRLk0ZQoNMHGMHd0UY=";
   };
 
-  allowGoReference = true;
-  doCheck = false;
-
   vendorHash = "sha256-HpWkPsRJ0vCqJi9LoZcVbzeoPQ2B9ftZwuS1r47W7Sc=";
 
   nativeBuildInputs = [ makeWrapper ];
 
+  allowGoReference = true;
+
   postPatch = ''
     # The gopls folder contains a Go submodule which causes a build failure
     # and lives in its own package named gopls.
     rm -r gopls
   '';
 
+  # Some tests start local HTTP servers which fails on macOS without this.
+  __darwinAllowLocalNetworking = true;
+
+  # Because GOFLAGS are passed through when running tests, the default of -mod=vendor breaks
+  # a bunch of tests which use modules without vendor directories.
+  preCheck = ''
+    export GOFLAGS="''${GOFLAGS//-mod=vendor/}"
+  '';
+
+  # Disable TestToolsCopyright which checks for a specific header, as this also scans the vendor
+  # directory created for the actual package and fails.
+  checkFlags = [ "-skip=^TestToolsCopyright$" ];
+
   # Set GOTOOLDIR for derivations adding this to buildInputs
   postInstall = ''
     mkdir -p $out/nix-support
