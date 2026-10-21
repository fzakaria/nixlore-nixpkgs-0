From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smg-grpc-proto: fix build
Date: Wed, 21 Oct 2026 11:44:41 +0000
Message-ID: <576800.patch.a2364ca4b8dc@nixpkgs.nixlore.dev>
In-Reply-To: <576800@nixpkgs.nixlore.dev>
References: <576800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576800/commits/a2364ca4b8dc5acb6d9ab066f2fe38b3042ddea0
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the grpcio-tools cap; that's required for upstream's CI because
they use protobuf 6, nixpkgs' tools already produce protobuf 7.
---
 .../development/python-modules/smg-grpc-proto/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/smg-grpc-proto/default.nix b/pkgs/development/python-modules/smg-grpc-proto/default.nix
index 22ecb9d97a4a..61a738fccd61 100644
--- a/pkgs/development/python-modules/smg-grpc-proto/default.nix
+++ b/pkgs/development/python-modules/smg-grpc-proto/default.nix
@@ -21,6 +21,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-qOoghyk0RyyU/6GSuvsqT3G8WRq0v7JAy1Z4ASEPvA8=";
   };
 
+  # Remove the grpcio-tools cap; that's required for upstream's CI
+  # because they use protobuf 6, nixpkgs' tools already produce
+  # protobuf 7.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"grpcio-tools>=1.81.1,<1.82"' '"grpcio-tools"'
+  '';
+
   build-system = [
     grpcio-tools
     setuptools
