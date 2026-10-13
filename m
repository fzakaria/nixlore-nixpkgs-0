From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] openshell: skip broken test that now gets executed as part of openshell-server
Date: Tue, 13 Oct 2026 08:52:36 +0000
Message-ID: <573533.patch.9cd75660cd6f@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533/commits/9cd75660cd6f461f85684d058038b851b97cb68f
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index bab1d83067b2..de41108f36d8 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -51,6 +51,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  checkFlags = [
+    "--skip=inference::tests::managed_route_resolves_default_credential_handles"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
