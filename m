From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprconf2lua: init at 1.6.0
Date: Wed, 12 Aug 2026 14:10:00 +0000
Message-ID: <551895.patch.d457696e18f7@nixpkgs.nixlore.dev>
In-Reply-To: <551895@nixpkgs.nixlore.dev>
References: <551895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551895/commits/d457696e18f75be5c1bf09fd6c63204beef3b365
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprconf2lua/package.nix | 45 ++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprconf2lua/package.nix

diff --git a/pkgs/by-name/hy/hyprconf2lua/package.nix b/pkgs/by-name/hy/hyprconf2lua/package.nix
new file mode 100644
index 000000000000..e8556b964324
--- /dev/null
+++ b/pkgs/by-name/hy/hyprconf2lua/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "hyprconf2lua";
+  version = "1.6.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Prateek-squadron";
+    repo = "hyprconf2lua";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JLkUsJ+2L4KxM9v3V56IP9JKgRcOKW2V8XsSHUecDfI=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  optional-dependencies = with python3Packages; {
+    dev = [
+      pytest
+    ];
+  };
+
+  pythonImportsCheck = [
+    "hyprconf2lua"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convert Hyprland .conf to Lua for v0.55+ — drop-in replacement for deprecated hyprlang. ~97% auto-conversion, 0% guesswork";
+    homepage = "https://github.com/Prateek-squadron/hyprconf2lua";
+    changelog = "https://github.com/Prateek-squadron/hyprconf2lua/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dwoffinden ];
+    mainProgram = "hyprconf2lua";
+  };
+})
