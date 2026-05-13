From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cel-go: add update script
Date: Wed, 13 May 2026 13:22:30 +0000
Message-ID: <519793.patch.6ee732d8f596@nixpkgs.nixlore.dev>
In-Reply-To: <519793@nixpkgs.nixlore.dev>
References: <519793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519793/commits/6ee732d8f5967782701d1f7f2777e8c2e6ec03f7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cel-go/package.nix |  5 +++++
 pkgs/by-name/ce/cel-go/update.sh   | 19 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100755 pkgs/by-name/ce/cel-go/update.sh

diff --git a/pkgs/by-name/ce/cel-go/package.nix b/pkgs/by-name/ce/cel-go/package.nix
index c74d5151f09e..de696d54c06d 100644
--- a/pkgs/by-name/ce/cel-go/package.nix
+++ b/pkgs/by-name/ce/cel-go/package.nix
@@ -62,6 +62,11 @@ buildGoModule (finalAttrs: {
     mv $out/bin/{main,cel-go}
   '';
 
+  passthru = {
+    inherit cel-spec;
+    updateScript = ./update.sh;
+  };
+
   meta = {
     changelog = "https://github.com/google/cel-go/releases/tag/${finalAttrs.src.tag}";
     description = "Fast, portable, non-Turing complete expression evaluation with gradual typing";
diff --git a/pkgs/by-name/ce/cel-go/update.sh b/pkgs/by-name/ce/cel-go/update.sh
new file mode 100755
index 000000000000..b0e22783692c
--- /dev/null
+++ b/pkgs/by-name/ce/cel-go/update.sh
@@ -0,0 +1,19 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix bash nix-update
+
+set -eou pipefail
+
+PACKAGE_DIR=$(realpath $(dirname $0))
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/google/cel-go/releases/latest | jq --raw-output .tag_name)
+latestVersion=$(echo "$latestTag" | sed 's/^v//')
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; cel-go.version or (lib.getVersion cel-go)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
+fi
+
+nix-update cel-go
+nix-update cel-go.cel-spec
