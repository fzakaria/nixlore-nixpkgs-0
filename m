From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] k3s: remove outdated substitution from builder
Date: Mon, 05 Jan 2026 08:39:31 +0000
Message-ID: <477079.patch.e28aff014726@nixpkgs.nixlore.dev>
In-Reply-To: <477079@nixpkgs.nixlore.dev>
References: <477079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477079/commits/e28aff014726739ab972c8c5f003df7ea8eff9ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed `go generate` from scripts/package-cli as codegen is no
longer used in the k3s repo.

See
https://github.com/k3s-io/k3s/commit/ed57fb5e61260b804d3f80482d18c5d2c658715d

(cherry picked from commit 0cc8862013137c5c0736ad9999ff0dce0f0c029c)
---
 pkgs/applications/networking/cluster/k3s/builder.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index fd968e386bbe..ec9532584d07 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -346,16 +346,6 @@ buildGoModule (finalAttrs: {
       --replace-fail '"$LDFLAGS $STATIC" -o' \
                 '"$LDFLAGS" -o'
 
-    # Upstream codegen fails with trimpath set. Removes "trimpath" for 'go generate':
-
-    substituteInPlace scripts/package-cli \
-      --replace-fail '"''${GO}" generate' \
-                'GOFLAGS="" \
-                 GOOS="${pkgsBuildBuild.go.GOOS}" \
-                 GOARCH="${pkgsBuildBuild.go.GOARCH}" \
-                 CC="${pkgsBuildBuild.stdenv.cc}/bin/cc" \
-                 "''${GO}" generate'
-
     # Add the -e flag to process "errornous" packages. We need to modify this because the upstream
     # build-time version detection doesn't work with a vendor directory.
     substituteInPlace scripts/version.sh \
