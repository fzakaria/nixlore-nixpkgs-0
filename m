From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jello-lang: init at 0-unstable-2025-01-07
Date: Tue, 06 Jan 2026 19:16:06 +0000
Message-ID: <477526.patch.033229ebe3b2@nixpkgs.nixlore.dev>
In-Reply-To: <477526@nixpkgs.nixlore.dev>
References: <477526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477526/commits/033229ebe3b24a09ecf2f11da5cbd0629d28cf06
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jello-lang/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/je/jello-lang/package.nix

diff --git a/pkgs/by-name/je/jello-lang/package.nix b/pkgs/by-name/je/jello-lang/package.nix
new file mode 100644
index 000000000000..38ed8612c932
--- /dev/null
+++ b/pkgs/by-name/je/jello-lang/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch2,
+  jellyfish,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "jello-lang";
+  version = "0-unstable-2025-01-07";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "codereport";
+    repo = "jello";
+    rev = "462c48d0613d3ef5e2c2c9771b3db64f0747ac89";
+    hash = "sha256-5pyJYV6UITtsjHUsyqdiyTXw3dK1ibZQpi8Z3E/L+xo=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/codereport/jello/pull/43
+      url = "https://github.com/codereport/jello/commit/16ea477b302a810d161303539c4145130b90544c.patch";
+      hash = "sha256-6ZbytV6jUPAoPbV4IAbP5YsgPcjZZ+chGo3Z1h3hg1E=";
+    })
+  ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [
+    python3Packages.colorama
+    python3Packages.prompt-toolkit
+  ];
+
+  # there are no tests
+  doCheck = false;
+
+  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ jellyfish ]}" ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Wrapper for Jellyfish (a fork of the Jelly programming language)";
+    homepage = "https://github.com/codereport/jello";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "jello";
+  };
+}
