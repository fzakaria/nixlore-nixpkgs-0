From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdterm: init at 2.0.0
Date: Fri, 17 Apr 2026 14:47:54 +0000
Message-ID: <510930.patch.2f78a71bb6f1@nixpkgs.nixlore.dev>
In-Reply-To: <510930@nixpkgs.nixlore.dev>
References: <510930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510930/commits/2f78a71bb6f1909a2f47f3e541ac1f97b9651373
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdterm/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/md/mdterm/package.nix

diff --git a/pkgs/by-name/md/mdterm/package.nix b/pkgs/by-name/md/mdterm/package.nix
new file mode 100644
index 000000000000..69496609ce8b
--- /dev/null
+++ b/pkgs/by-name/md/mdterm/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdterm";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bahdotsh";
+    repo = "mdterm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a4Ba5QdrLuLgfB/QVpUYEpQ6rRSqTdz8zXcLwOGzjJM=";
+  };
+
+  cargoHash = "sha256-YUPKUFfbzL/1peXEAX5EDehWq4hFwxJLkP2DBDkY23E=";
+
+  meta = {
+    description = "A terminal-based Markdown browser";
+    homepage = "https://github.com/bahdotsh/mdterm";
+    changelog = "https://github.com/bahdotsh/mdterm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "mdterm";
+    maintainers = with lib.maintainers; [ pborzenkov ];
+  };
+})
