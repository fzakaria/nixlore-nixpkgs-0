From: "damidoug" <contact@damidoug.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: use nix-shell shebang and npm registry in update script
Date: Sun, 28 Jun 2026 13:07:24 +0000
Message-ID: <536298.patch.1883fdef3e46@nixpkgs.nixlore.dev>
In-Reply-To: <536298@nixpkgs.nixlore.dev>
References: <536298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536298/commits/1883fdef3e46865add79e9e88ae4e6729918a8bf
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
index fd0e340365a5..ded658679d0a 100755
--- a/pkgs/by-name/cl/claude-code/update.sh
+++ b/pkgs/by-name/cl/claude-code/update.sh
@@ -1,5 +1,5 @@
-#!/usr/bin/env nix
-#!nix shell --ignore-environment .#cacert .#coreutils .#curl .#bash --command bash
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl jq
 
 set -euo pipefail
 
@@ -7,6 +7,6 @@ cd "$(dirname "${BASH_SOURCE[0]}")"
 
 BASE_URL="https://downloads.claude.ai/claude-code-releases"
 
-VERSION="${1:-$(curl -fsSL "$BASE_URL/latest")}"
+VERSION="${1:-$(curl -fsSL "https://registry.npmjs.org/@anthropic-ai/claude-code/latest" | jq -r '.version')}"
 
 curl -fsSL "$BASE_URL/$VERSION/manifest.json" --output manifest.json
