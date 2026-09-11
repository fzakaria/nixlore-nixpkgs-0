From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab-elasticsearch-indexer: 5.14.7 -> 5.14.13
Date: Fri, 11 Sep 2026 07:06:41 +0000
Message-ID: <562181.patch.2423731b94ec@nixpkgs.nixlore.dev>
In-Reply-To: <562181@nixpkgs.nixlore.dev>
References: <562181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562181/commits/2423731b94ec176c4a33e03dc7687ff861d8292f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-3-2-released
https://gitlab.com/gitlab-org/gitlab-elasticsearch-indexer/-/blob/v5.14.13/CHANGELOG.md?ref_type=tags#51413-2026-09-04
(cherry picked from commit 5f2a4f5011c63a7948a37ae9c70fcd0a6a2112e9)
---
 .../gi/gitlab-elasticsearch-indexer/package.nix      | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
index 8fe4d80326c1..0e00a52b39af 100644
--- a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
+++ b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
@@ -11,17 +11,23 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gitlab-elasticsearch-indexer";
-  version = "5.14.7";
+  version = "5.14.13";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-elasticsearch-indexer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1fVBCem23X8u1NQ6ph37EiXRvMpzF/8Yac+VefAe9Yg=";
+    hash = "sha256-HtsZHxdRlopndeJp0dwza9AUsjbkx17gtqnF6XnIe7o=";
   };
 
-  vendorHash = "sha256-cUHXrUd+pSMiS6iSwKKA+o1B6ZHbaQYHYPeVk1Y6wYM=";
+  # A dependency rather than an actual package to build.
+  # Can be removed once GitLab Elasticsearch Indexer upstreams their changes
+  excludedPackages = [
+    "third_party/icu"
+  ];
+
+  vendorHash = "sha256-hUArtddPPhj06A4pN8F1sUVXTfVBzlytJ977neTKw34=";
 
   buildInputs = [ icu ];
   nativeBuildInputs = [ pkg-config ];
