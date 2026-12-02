From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] probe-rs-udev-rules: init at 0-unstable-2026-10-06
Date: Wed, 02 Dec 2026 03:28:23 +0000
Message-ID: <596395.patch.eb37699b7317@nixpkgs.nixlore.dev>
In-Reply-To: <596395@nixpkgs.nixlore.dev>
References: <596395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596395/commits/eb37699b731751f076e9b19a6a3861eb745d7edd
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/probe-rs-udev-rules/package.nix        | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/pr/probe-rs-udev-rules/package.nix

diff --git a/pkgs/by-name/pr/probe-rs-udev-rules/package.nix b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
new file mode 100644
index 000000000000..a9c9832bc358
--- /dev/null
+++ b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  writeShellScript,
+  curl,
+  jq,
+  gnused,
+  lib,
+}:
+let
+  rev = "2770cdb68de046dbcab17806a81b1e76644b2f1c";
+  rulesPath = "public/files/69-probe-rs.rules";
+in
+stdenvNoCC.mkDerivation {
+  pname = "probe-rs-udev-rules";
+  version = "0-unstable-2026-10-06";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/probe-rs/webpage/${rev}/${rulesPath}";
+    hash = "sha256-CfLqWaVzR2h2ZxhN/NETb2Zj38D/3BHrjrjZjzHatF0=";
+  };
+
+  phases = [ "installPhase" ];
+
+  installPhase = "install -D $src $out/lib/udev/rules.d/69-probe-rs.rules";
+
+  passthru.updateScript = writeShellScript "update-probe-rs-udev-rules" ''
+    set -euo pipefail
+    PATH=${
+      lib.makeBinPath [
+        curl
+        jq
+        gnused
+      ]
+    }:$PATH
+
+    res=$(curl -sf "https://api.github.com/repos/probe-rs/webpage/commits?path=${rulesPath}&per_page=1")
+    newRev=$(jq -r '.[0].sha' <<< "$res")
+    newDate=$(jq -r '.[0].commit.committer.date[:10]' <<< "$res")
+
+    if [ "$newRev" = "${rev}" ]; then
+      echo "already at $newRev"
+      exit 0
+    fi
+
+    newHash=$( \
+      nix store prefetch-file --json \
+      "https://raw.githubusercontent.com/probe-rs/webpage/$newRev/${rulesPath}" \
+      | jq -r .hash \
+    )
+
+    file=$( \
+      nix-instantiate --eval --strict --json -A "$UPDATE_NIX_ATTR_PATH.meta.position" \
+      | jq -r 'split(":")[0]' \
+    )
+
+    sed -i \
+      -e "s|^  rev = \".*\";|  rev = \"$newRev\";|" \
+      -e "s|^  version = \".*\";|  version = \"0-unstable-$newDate\";|" \
+      -e "s|^    hash = \".*\";|    hash = \"$newHash\";|" \
+      "$file"
+  '';
+
+  meta = with lib; {
+    description = "udev rules for probe-rs";
+    homepage = "https://probe.rs";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ justdeeevin ];
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+}
