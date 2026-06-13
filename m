From: =?utf-8?q?Moritz_B=C3=B6hme?= <git-207b3e3a@moritz.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimhjkl: init at 0.5.1
Date: Sat, 13 Jun 2026 09:02:25 +0000
Message-ID: <531292.patch.aaf0d6f6d9ce@nixpkgs.nixlore.dev>
In-Reply-To: <531292@nixpkgs.nixlore.dev>
References: <531292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531292/commits/aaf0d6f6d9ce78f8e5226c7ad9eb8e66d7263391
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimhjkl/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/vi/vimhjkl/package.nix

diff --git a/pkgs/by-name/vi/vimhjkl/package.nix b/pkgs/by-name/vi/vimhjkl/package.nix
new file mode 100644
index 000000000000..8ae06e3c9d42
--- /dev/null
+++ b/pkgs/by-name/vi/vimhjkl/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "vimhjkl";
+  version = "0.5.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "S-Sigdel";
+    repo = "vimhjkl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1Hh6bXuuK3udixgU32yFWkBa9NA3Z7kqI50ynSGCZ+o=";
+  };
+
+  build-system = [
+    python3Packages.uv-build
+  ];
+
+  pythonImportsCheck = [
+    "vimhjkl"
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11,<0.12" "uv_build"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Learn vim from your terminal with spaced repetition";
+    homepage = "https://github.com/S-Sigdel/vimhjkl";
+    changelog = "https://github.com/S-Sigdel/vimhjkl/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MoritzBoehme ];
+    mainProgram = "vimhjkl";
+  };
+})
