From: "Valentin Boettcher" <hiro@protagon.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grasp: init at 1.0.1
Date: Sun, 25 Jan 2026 19:57:48 +0000
Message-ID: <483741.patch.348f8191c48a@nixpkgs.nixlore.dev>
In-Reply-To: <483741@nixpkgs.nixlore.dev>
References: <483741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483741/commits/348f8191c48a10f30d0a36a148a2b37c6a235d85
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grasp/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gr/grasp/package.nix

diff --git a/pkgs/by-name/gr/grasp/package.nix b/pkgs/by-name/gr/grasp/package.nix
new file mode 100644
index 000000000000..3ed03cb39e02
--- /dev/null
+++ b/pkgs/by-name/gr/grasp/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+let
+  inherit (python3.pkgs)
+    buildPythonApplication
+    hatchling
+    hatch-vcs
+    toxCheckHook
+    ;
+in
+buildPythonApplication rec {
+  pname = "grasp-packaend";
+  version = "1.0.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "karlicoss";
+    repo = "grasp";
+    tag = "v${version}";
+    hash = "sha256-4eHY58ulvLGkKHfEishRlWPI52juxWP2zzUDwRmTM/k=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  nativeBuildInputs = [
+    hatch-vcs
+  ];
+
+  nativeCheckInputs = [
+    toxCheckHook
+  ];
+
+  meta = {
+    description = "Backend for grasp browser extension";
+    mainProgram = "grasp_backend";
+    homepage = "https://github.com/karlicoss/grasp/";
+    license = lib.licenses.mit;
+  };
+}
