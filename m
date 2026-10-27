From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.llama-index-readers-file: add missing pandas dependency
Date: Tue, 27 Oct 2026 17:31:40 +0000
Message-ID: <579724.patch.c93021b46f5b@nixpkgs.nixlore.dev>
In-Reply-To: <579724@nixpkgs.nixlore.dev>
References: <579724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579724/commits/c93021b46f5b0c12de5a38674886741ab8532171
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pandas is a runtime requirement in pyproject.toml, but it was only
available because llama-index-core propagated it. The next
llama-index-core commit stops propagating pandas, which would fail the
runtime dependency check.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/llama-index-readers-file/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/llama-index-readers-file/default.nix b/pkgs/development/python-modules/llama-index-readers-file/default.nix
index e85ee204fa90..b7e3b83e7603 100644
--- a/pkgs/development/python-modules/llama-index-readers-file/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-file/default.nix
@@ -6,6 +6,7 @@
   fetchPypi,
   hatchling,
   llama-index-core,
+  pandas,
   pymupdf,
   pypdf,
   striprtf,
@@ -35,6 +36,7 @@ buildPythonPackage (finalAttrs: {
     beautifulsoup4
     defusedxml
     llama-index-core
+    pandas
     pymupdf
     pypdf
     striprtf
