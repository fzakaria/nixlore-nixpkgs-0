From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goarista: fix update script for arbitrary tag prefixes
Date: Sat, 31 Oct 2026 21:42:59 +0000
Message-ID: <581549.patch.185154f8e972@nixpkgs.nixlore.dev>
In-Reply-To: <581549@nixpkgs.nixlore.dev>
References: <581549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581549/commits/185154f8e97213b40955217978cba9602ed7370b
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update --version branch prefixes the version with the latest tag.
The script only stripped ockafka-v0.0.5, so a new upstream tag
(untagged-ac532b8620c4bd49962c) leaked into the version string, see
#525612. Replace any tag prefix with 0 instead.
---
 pkgs/by-name/go/goarista/update.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goarista/update.sh b/pkgs/by-name/go/goarista/update.sh
index 900cb5dc9643..d5a80b0f3f51 100755
--- a/pkgs/by-name/go/goarista/update.sh
+++ b/pkgs/by-name/go/goarista/update.sh
@@ -5,7 +5,7 @@ set -eou pipefail
 
 nix-update pkgs.goarista --version branch
 
-# The last github release in 2020 was named ockafka-v0.0.5.
-# I don't want this in the version name, it's from when Arista
-# was doing per-package releases in the repo, and not just trunk
-sed -i 's/ockafka-v0\.0\.5-/0-/' pkgs/by-name/go/goarista/package.nix
+# nix-update prefixes the version with the latest tag (e.g. the 2020
+# per-package release ockafka-v0.0.5, or stray tags like untagged-<hash>).
+# None of those describe trunk, so always use 0 as the version prefix.
+sed -i -E 's/version = "[^"]*-unstable-/version = "0-unstable-/' pkgs/by-name/go/goarista/package.nix
