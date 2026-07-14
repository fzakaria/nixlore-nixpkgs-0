From: "petalmaya" <rinslolss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutesetup: init at 0.1.0.0
Date: Tue, 14 Jul 2026 10:04:39 +0000
Message-ID: <541748.patch.6ab7c5a4ab2c@nixpkgs.nixlore.dev>
In-Reply-To: <541748@nixpkgs.nixlore.dev>
References: <541748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541748/commits/6ab7c5a4ab2c2a17ec03d9d59997baa4fd6b1a46
X-GitHub-Login: petalmaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutesetup/package.nix | 56 +++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/cu/cutesetup/package.nix

diff --git a/pkgs/by-name/cu/cutesetup/package.nix b/pkgs/by-name/cu/cutesetup/package.nix
new file mode 100644
index 000000000000..eb8c45f58fd2
--- /dev/null
+++ b/pkgs/by-name/cu/cutesetup/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  haskellPackages,
+  fetchFromGitHub,
+}:
+
+haskellPackages.mkDerivation {
+  pname = "cutesetup";
+  version = "0.1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "petalmaya";
+    repo = "cutesetup";
+    rev = "ab3cc74b5d0a7d3d3685f14d86f66d225d7c50d4";
+    hash = "sha256-55kvQM2SWtK1bF+5DHaPdOBs4emVulmHkiqPA0qdAy8=";
+  };
+
+  isExecutable = true;
+
+  executableHaskellDepends = with haskellPackages; [
+    base
+    brick
+    vty
+    vty-unix
+    vty-crossplatform
+    text
+    containers
+    microlens
+    microlens-platform
+    vector
+    directory
+    filepath
+    process
+    aeson
+    bytestring
+    async
+    stm
+  ];
+
+  testHaskellDepends = with haskellPackages; [
+    base
+    containers
+    directory
+    filepath
+    process
+    aeson
+    bytestring
+    vector
+    QuickCheck
+  ];
+
+  license = lib.licenses.mit;
+  maintainers = [ lib.maintainers.redhood ];
+  mainProgram = "cutesetup";
+  description = "Cute TUI for scaffolding Nix devshells";
+}
