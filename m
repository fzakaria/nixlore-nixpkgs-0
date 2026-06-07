From: "phibkro" <71797726+phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: use `tag` field for llama.cpp pin + drop redundant version comment
Date: Sun, 07 Jun 2026 22:52:47 +0000
Message-ID: <529300.patch.662ac762a4f8@nixpkgs.nixlore.dev>
In-Reply-To: <529300@nixpkgs.nixlore.dev>
References: <529300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529300/commits/662ac762a4f8dbf71759e1b9d195cc237c8e2367
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses two review comments — different reviewers, same direction:

* @SuperSandro2000 on the original PR #528150 (line 118 of
  pkgs/by-name/ol/ollama/package.nix): "Why are we not using tag if
  there is a tag?". Drop the SHA + `# tag b9509` shape that required
  reviewers to cross-check the SHA matched the inline comment.

* @prusnak on this follow-up #528374: "I think we should use `tag`
  instead of `rev`." `fetchFromGitHub`'s dedicated `tag` field is
  preferred over `rev = "<tag-string>"` — same git object, same
  tarball, same hash, but signals intent at the schema level and
  renders into the store path nicely.

* Line 113 prose comment (the other half of SuperSandro's review on
  #528150): "We should not repeat the version in this comment and
  have to update that, too, on every update." Drop `currently b9509`
  from the prose; the remaining text explains the mechanism (tracks
  upstream's `LLAMA_CPP_VERSION` file, pre-staged because
  FetchContent can't network in the sandbox) without naming a
  specific version that would drift on every bump.

Pure source-readability change. `nix-build -A ollama --no-out-link`
on x86_64-linux produces the same store path as master, confirming
the tag resolves to the same git object → same tarball → same hash
→ no rebuild impact.

The same lines exist on `release-26.05` via the original backport
#528272; happy to mirror this fix there if you apply the
`backport release-26.05` label.

Assisted-by: Claude <noreply@anthropic.com>
(cherry picked from commit 1e9315fd0c7b8117528beaafa9a31ce72242963f)
---
 pkgs/by-name/ol/ollama/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index dc4acb7722d8..00a6b0d06fd2 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -109,13 +109,13 @@ let
   cudaPath = lib.removeSuffix "-${cudaMajorVersion}" cudaToolkit;
 
   # Since v0.30, llama.cpp is consumed via CMake FetchContent rather than
-  # vendored in-tree. Pre-stage the pinned commit (read from upstream's
-  # `LLAMA_CPP_VERSION` file — currently `b9509`) so the FetchContent step
-  # uses our copy instead of trying to clone over the network in the sandbox.
+  # vendored in-tree. Pre-stage the pin (tracks upstream's
+  # `LLAMA_CPP_VERSION` file) so the FetchContent step uses our copy
+  # instead of trying to clone over the network in the sandbox.
   llamaCppSrc = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
-    rev = "6f3a9f3dee3c27545371044a3a38005721ac8a8e"; # tag b9509
+    tag = "b9509";
     hash = "sha256-bO1ucb/+vidj/EYzNCssotjte9NlVLdjC794jToNNeM=";
   };
 
