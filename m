From: "Xavier Lambein" <xavier@lambein.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] automerge-repo-sync-server: init at 0.2.8
Date: Sat, 27 Sep 2025 20:31:16 +0000
Message-ID: <446763.patch.4cede67dce1d@nixpkgs.nixlore.dev>
In-Reply-To: <446763@nixpkgs.nixlore.dev>
References: <446763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446763/commits/4cede67dce1dfc43e9e14cc4527b695ecd0c3b2a
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/automerge-repo-sync-server/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/au/automerge-repo-sync-server/package.nix

diff --git a/pkgs/by-name/au/automerge-repo-sync-server/package.nix b/pkgs/by-name/au/automerge-repo-sync-server/package.nix
new file mode 100644
index 000000000000..6bf7360144df
--- /dev/null
+++ b/pkgs/by-name/au/automerge-repo-sync-server/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYarnPackage,
+  fetchYarnDeps,
+}:
+mkYarnPackage rec {
+  pname = "automerge-repo-sync-server";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "automerge";
+    repo = "automerge-repo-sync-server";
+    rev = "v${version}";
+    hash = "sha256-41aWP0vzAQrppalA8Kw+zBD2ERgQI0mQNnHtnGmAMEU=";
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-IHIxBnJOLI97vPxcbUdrdXfK/SJBYNZcndME7AzOShc=";
+  };
+
+  doDist = false;
+
+  meta = with lib; {
+    description = "A very simple automerge-repo synchronization server.";
+    homepage = "https://github.com/automerge/automerge-repo-sync-server";
+    changelog = "https://github.com/automerge/automerge-repo-sync-server/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ xlambein ];
+    mainProgram = "automerge-repo-sync-server";
+    platforms = platforms.all;
+  };
+}
