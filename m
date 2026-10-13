From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] openshell: Skip stateful tests
Date: Tue, 13 Oct 2026 08:52:37 +0000
Message-ID: <573533.patch.5a1ae6a78899@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533/commits/5a1ae6a78899d70c8b22d21601c9fdb05e3ec170
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index de41108f36d8..5d7e07e284b3 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -52,7 +52,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   checkFlags = [
+    # This is coming additionally from the server.
     "--skip=inference::tests::managed_route_resolves_default_credential_handles"
+    # These two need internet access to resolve google.
+    "--skip=proxy::tests::test_forward_public_ip_allowed_without_allowed_ips"
+    "--skip=proxy::tests::test_resolve_check_allowed_ips_rejects_outside_allowlist"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
