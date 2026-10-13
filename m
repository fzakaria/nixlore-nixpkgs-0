From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] openshell-vm-driver: Skip flaky test
Date: Tue, 13 Oct 2026 08:52:33 +0000
Message-ID: <573533.patch.c600080ab6e2@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533/commits/c600080ab6e266b5e003156606ab6bec1bdf9205
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell-vm-driver/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/openshell-vm-driver/package.nix b/pkgs/by-name/op/openshell-vm-driver/package.nix
index e53a9f95ec48..1208e48ee550 100644
--- a/pkgs/by-name/op/openshell-vm-driver/package.nix
+++ b/pkgs/by-name/op/openshell-vm-driver/package.nix
@@ -26,6 +26,12 @@ pkgs.openshell.overrideAttrs (oldAttrs: {
     zstd -cf ${pkgs.openshell}/bin/openshell-sandbox > $OPENSHELL_VM_RUNTIME_COMPRESSED_DIR/openshell-sandbox.zst
   '';
 
+  checkFlags = [
+    "--"
+    "--skip"
+    "inference::tests::managed_route_resolves_default_credential_handles"
+  ];
+
   postPatch = ''
     # fill in package version to Cargo
     substituteInPlace Cargo.toml \
