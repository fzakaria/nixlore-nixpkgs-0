From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] build-support/docker: use correct GOARCH source
Date: Tue, 10 Nov 2026 17:21:47 +0000
Message-ID: <586267.patch.1915e0ef7691@nixpkgs.nixlore.dev>
In-Reply-To: <586267@nixpkgs.nixlore.dev>
References: <586267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586267/commits/1915e0ef7691dffdc7b5b83a955b9396c57fb8be
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 8efa2aedc601..262f0e29c718 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -84,9 +84,8 @@ let
   # The OCI Image specification recommends that configurations use values listed
   # in the Go Language document for GOARCH.
   # Reference: https://github.com/opencontainers/image-spec/blob/master/config.md#properties
-  # For the mapping from Nixpkgs system parameters to GOARCH, we can reuse the
-  # mapping from the go package.
-  defaultArchitecture = go.GOARCH;
+  # We reuse the mapping from Nixpkgs system parameters to GOARCH for that purpose.
+  defaultArchitecture = stdenv.hostPlatform.go.GOARCH;
 
   compressors = {
     none = {
