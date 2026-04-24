From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stui: init at 0.3.6
Date: Fri, 24 Apr 2026 00:32:12 +0000
Message-ID: <512949.patch.b0069eee03d9@nixpkgs.nixlore.dev>
In-Reply-To: <512949@nixpkgs.nixlore.dev>
References: <512949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512949/commits/b0069eee03d9f2d5c6cb25cd57bcdc9c2b82d70f
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stui/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/st/stui/package.nix

diff --git a/pkgs/by-name/st/stui/package.nix b/pkgs/by-name/st/stui/package.nix
new file mode 100644
index 000000000000..ed56b2168dec
--- /dev/null
+++ b/pkgs/by-name/st/stui/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "stui";
+  version = "0.3.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mil-ad";
+    repo = "stui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-shdQcjPs65fFdbCQG/nhKgXhHzrFrqHflrq0RmknR20=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  dependencies = [
+    python3.pkgs.urwid
+    python3.pkgs.fabric
+  ];
+
+  pythonImportsCheck = [
+    "stui"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Slurm dashboard for the terminal";
+    homepage = "https://github.com/mil-ad/stui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nemeott ];
+    mainProgram = "stui";
+  };
+})
