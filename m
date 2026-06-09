From: "Sebastian Daehne" <daehne@rshc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-unwrapped: remove stale attrs patch
Date: Tue, 09 Jun 2026 22:18:20 +0000
Message-ID: <530116.patch.4ef88e581cbf@nixpkgs.nixlore.dev>
In-Reply-To: <530116@nixpkgs.nixlore.dev>
References: <530116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530116/commits/4ef88e581cbf453a419bbee1fc90db5304187ee3
X-GitHub-Login: seb-daehne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Synapse 1.154.0 already lowered its attrs requirement to attrs>=19.2.0,!=21.1.0 upstream.

The release-25.11 package still tried to rewrite the previous attrs>=26.1.0 requirement, which made patchPhase fail because that string no longer exists in pyproject.toml.

Remove the obsolete postPatch instead of replacing it with another rewrite.

Not-cherry-picked-because: This fixes a release-25.11-only stale postPatch; master does not contain the obsolete patch.

Assisted-by: Codex (GPT-5)
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index 93642f436e91..4164228de77b 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -29,11 +29,6 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-Cu5bXS6BprXr/dwkNXDjcP9hOfqQddoC5BxOus4rteM=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "attrs>=26.1.0,!=21.1.0" "attrs>=19.2.0,!=21.1.0"
-  '';
-
   build-system =
     with python3Packages;
     [
