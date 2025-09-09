From: "kolaente" <k@knt.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abra: init at 0.10.1-beta
Date: Tue, 09 Sep 2025 11:38:30 +0000
Message-ID: <441439.patch.5e5fd6f4bc9c@nixpkgs.nixlore.dev>
In-Reply-To: <441439@nixpkgs.nixlore.dev>
References: <441439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441439/commits/5e5fd6f4bc9cee441b80f729bf4039069d6995f0
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abra/package.nix | 59 ++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ab/abra/package.nix

diff --git a/pkgs/by-name/ab/abra/package.nix b/pkgs/by-name/ab/abra/package.nix
new file mode 100644
index 000000000000..1bf8648d6eb7
--- /dev/null
+++ b/pkgs/by-name/ab/abra/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  writeScript,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "abra";
+  version = "0.11.0-beta";
+
+  src = fetchFromGitea {
+    domain = "git.coopcloud.tech";
+    owner = "toolshed";
+    repo = "abra";
+    rev = finalAttrs.version;
+    hash = "sha256-m0x5uC6E5p3Yj/oFw37s1e0biaF8Qh3hP4d9jew8mlA=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "cmd/abra" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = writeScript "update-abra" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq nix-update
+
+    set -euo pipefail
+
+    # Get latest release from Gitea API, sorted by published date
+    latest_version=$(curl -s "https://git.coopcloud.tech/api/v1/repos/toolshed/abra/releases" | \
+      jq -r 'sort_by(.published_at) | reverse | .[0].tag_name')
+
+    if [ -z "$latest_version" ] || [ "$latest_version" = "null" ]; then
+      echo "Could not find latest release"
+      exit 1
+    fi
+
+    echo "Latest version by release date: $latest_version"
+
+    nix-update --version="$latest_version" abra
+  '';
+
+  meta = {
+    description = "The Co-op Cloud utility belt - command-line tool for Co-op Cloud";
+    mainProgram = "abra";
+    homepage = "https://docs.coopcloud.tech/abra";
+    changelog = "https://git.coopcloud.tech/toolshed/abra/releases/tag/${finalAttrs.version}";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kolaente ];
+  };
+})
