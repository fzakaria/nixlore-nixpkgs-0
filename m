From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rustPlatform.fetchCargoVendor: make hash argument overridable
Date: Fri, 03 Jul 2026 23:20:44 +0000
Message-ID: <538272.patch.0518f09f2b31@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272/commits/0518f09f2b313c5bf5852b905b51ca846c79766b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index b47dcb3bed59..192d6cf5b7eb 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -63,6 +63,10 @@ lib.extendMkDerivation {
 
 # TODO: add asserts about pname version and name
     {
+      inherit
+        hash
+        ;
+
       name = "${name}-vendor-staging";
 
       impureEnvVars = lib.fetchers.proxyImpureEnvVars;
@@ -92,7 +96,7 @@ lib.extendMkDerivation {
       dontInstall = true;
       dontFixup = true;
 
-      outputHash = if hash == "" then lib.fakeHash else hash;
+      outputHash = if finalAttrs.hash == "" then lib.fakeHash else finalAttrs.hash;
       outputHashMode = "recursive";
     }
     # Trick to avoid repetitive `{ <attrname> = args.<attrname> or ...; }`
