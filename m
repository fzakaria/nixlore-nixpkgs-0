From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-cpp: fix build by adding missing `#include <algorithm>`
Date: Sun, 08 Mar 2026 17:28:01 +0000
Message-ID: <497965.patch.0f88ef7c4b2b@nixpkgs.nixlore.dev>
In-Reply-To: <497965@nixpkgs.nixlore.dev>
References: <497965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497965/commits/0f88ef7c4b2b873b834ae44fa0f79e8fdaf69de1
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build failure: https://hydra.nixos.org/build/323365915
---
 pkgs/by-name/go/google-cloud-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
index f4f898ec615e..cf3d824a9fd6 100644
--- a/pkgs/by-name/go/google-cloud-cpp/package.nix
+++ b/pkgs/by-name/go/google-cloud-cpp/package.nix
@@ -54,11 +54,16 @@ stdenv.mkDerivation (finalAttrs: {
   # but the target was not found.
   #
   # So, we explicitly add `universe_domain` to the list of default features
+  #
+  # Also, we add the missing `<algorithm>` header to fix
+  # "error: 'transform' is not a member of 'std'"
   postPatch = ''
     substituteInPlace cmake/GoogleCloudCppFeatures.cmake \
       --replace-fail \
         "bigtable;bigquery;iam;logging;pubsub;spanner;storage" \
         "bigtable;bigquery;iam;logging;pubsub;spanner;storage;universe_domain" \
+
+    sed -e '1i #include <algorithm>' -i google/cloud/testing_util/command_line_parsing.cc
   '';
 
   nativeBuildInputs = [
