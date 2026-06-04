From: "Joel Holdsworth" <joel@airwebreathe.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-hunk-tool: init at 0.1.0-unstable-2025-05-25
Date: Thu, 04 Jun 2026 17:47:52 +0000
Message-ID: <528053.patch.b2d11b400124@nixpkgs.nixlore.dev>
In-Reply-To: <528053@nixpkgs.nixlore.dev>
References: <528053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528053/commits/b2d11b400124f46a425d7f09973b18018712488b
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/jj/jj-hunk-tool/package.nix | 38 ++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-hunk-tool/package.nix

diff --git a/pkgs/by-name/jj/jj-hunk-tool/package.nix b/pkgs/by-name/jj/jj-hunk-tool/package.nix
new file mode 100644
index 000000000000..4bc390322c5e
--- /dev/null
+++ b/pkgs/by-name/jj/jj-hunk-tool/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  jujutsu,
+  git,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "jj-hunk-tool";
+  version = "0.1.0-unstable-2025-05-25";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mvzink";
+    repo = "jj-hunk-tool";
+    rev = "4ca39466fe0eaefdb021be09b2d6b059ab375e6a";
+    hash = "sha256-nYQJ8RpONi5P7mrXAxAvNmTrAlcxh/6ykYQCyGb5ahA=";
+  };
+
+  cargoHash = "sha256-qH/R0+urKZX3qtD6wt42hjgBOtu170HaR3SegRNlkh4=";
+
+  nativeCheckInputs = [
+    jujutsu
+    git
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Non-interactive hunk-level jj operations";
+    homepage = "https://github.com/mvzink/jj-hunk-tool";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jhol ];
+    mainProgram = "jj-hunk-tool";
+  };
+}
