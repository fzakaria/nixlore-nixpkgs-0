From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] HACK: add check-cygwin script
Date: Tue, 30 Sep 2025 16:25:02 +0000
Message-ID: <447520.patch.049e54152e34@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/049e54152e34d42d6c029b34b8608ef401ce0b24
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 check-cygwin | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100755 check-cygwin

diff --git a/check-cygwin b/check-cygwin
new file mode 100755
index 000000000000..818e0f5175c2
--- /dev/null
+++ b/check-cygwin
@@ -0,0 +1,14 @@
+#!/bin/sh
+set -eo pipefail
+echo BAD:
+nix derivation show -r .#cygwinSystem.config.system.build.tarball.stdenvDeps \
+    | jq -r 'map_values(select(.system == "x86_64-cygwin")) | keys_unsorted .[]'
+
+nix derivation show -r -f. --argstr system x86_64-cygwin nix \
+    | jq -r 'map_values(select(.system == "x86_64-linux")) | keys_unsorted .[]' \
+    | sort > target
+nix derivation show -r .#cygwinSystem.config.system.build.tarball.stdenvDeps \
+    | jq -r 'map_values(select(.system == "x86_64-linux")) | keys_unsorted .[]' \
+    | sort > bootstrap
+echo MISSING:
+comm -13 bootstrap target
