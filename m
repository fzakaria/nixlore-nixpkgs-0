From: "Trent Baldwin" <trent.baldwin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-art: init at 0.5.0
Date: Sun, 08 Feb 2026 20:13:08 +0000
Message-ID: <488441.patch.401b49348208@nixpkgs.nixlore.dev>
In-Reply-To: <488441@nixpkgs.nixlore.dev>
References: <488441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488441/commits/401b4934820811730520ad7bbaa573cec88ec7a4
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-art/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlab-art/package.nix

diff --git a/pkgs/by-name/gi/gitlab-art/package.nix b/pkgs/by-name/gi/gitlab-art/package.nix
new file mode 100644
index 000000000000..e569672da9bb
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-art/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "gitlab-art";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kosma";
+    repo = "gitlab-art";
+    tag = "v${version}";
+    hash = "sha256-j1MdkZUGMfrzowdhjJKhZqwN07JusaJsGkFu78IFdTY=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    pyaml
+    platformdirs
+    click
+    python-gitlab
+  ];
+
+  meta = {
+    description = "Pull cross-project Gitlab artifact dependencies";
+    homepage = "https://github.com/kosma/gitlab-art";
+    changelog = "https://github.com/kosma/gitlab-art/releases/tag/${src.tag}";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ tbaldwin ];
+    mainProgram = "art";
+  };
+}
