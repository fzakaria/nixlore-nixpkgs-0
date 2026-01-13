From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sembr: init at 0.2.3-unstable-2025-08-03
Date: Tue, 13 Jan 2026 10:24:11 +0000
Message-ID: <479632.patch.a13bc3ed1777@nixpkgs.nixlore.dev>
In-Reply-To: <479632@nixpkgs.nixlore.dev>
References: <479632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479632/commits/a13bc3ed177746127612d1c31e26aa8e9618b6cb
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sembr/default.nix          | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/sembr/default.nix

diff --git a/pkgs/development/python-modules/sembr/default.nix b/pkgs/development/python-modules/sembr/default.nix
new file mode 100644
index 000000000000..3c74d002e181
--- /dev/null
+++ b/pkgs/development/python-modules/sembr/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  accelerate,
+  fastmcp,
+  flask,
+  magika,
+  mcp,
+  numpy,
+  pydantic,
+  requests,
+  torch,
+  tqdm,
+  transformers,
+  tree-sitter,
+  tree-sitter-markdown,
+
+  cudaSupport ? torch.cudaSupport,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sembr";
+  version = "0.2.3-unstable-2025-08-03"; # no tagged release upstream yet
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "admk";
+    repo = "sembr";
+    rev = "8cd0e83615b6b94fd09aa67d191cf4c07466c41a";
+    hash = "sha256-mnigzatTsYpub3paizkKp9PmIpKm/F2owQBFzkiJM+8=";
+  };
+
+  postPatch = ''
+    # Fix setuptools package discovery to include processors subpackage
+    substituteInPlace pyproject.toml \
+      --replace-fail 'include = ["sembr"]' 'include = ["sembr", "sembr.*"]'
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    accelerate
+    fastmcp
+    flask
+    magika
+  ]
+  ++ mcp.optional-dependencies.cli
+  ++ [
+    numpy
+    pydantic
+    requests
+    torch
+    tqdm
+    transformers
+    tree-sitter
+    tree-sitter-markdown
+  ];
+
+  pythonImportsCheck = [
+    "sembr"
+    "sembr.processors"
+  ];
+
+  passthru = {
+    inherit cudaSupport;
+  };
+
+  meta = {
+    description = "Semantic line breaker powered by transformers";
+    homepage = "https://github.com/admk/sembr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ daniel-fahey ];
+    mainProgram = "sembr";
+    # thrift tests fail on x86_64-darwin, breaking the transformers dependency chain
+    broken = stdenv.hostPlatform.system == "x86_64-darwin";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2bbbc404c6b..5d3f35c861e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17051,6 +17051,8 @@ self: super: with self; {
 
   semaphore-bot = callPackage ../development/python-modules/semaphore-bot { };
 
+  sembr = callPackage ../development/python-modules/sembr { };
+
   semchunk = callPackage ../development/python-modules/semchunk { };
 
   semgrep = callPackage ../development/python-modules/semgrep {
