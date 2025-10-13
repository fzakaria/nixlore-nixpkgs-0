From: "monk3yd" <jegajardog@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.puccinialin: init at 0.1.5
Date: Mon, 13 Oct 2025 03:49:06 +0000
Message-ID: <451547.patch.143d240b9f88@nixpkgs.nixlore.dev>
In-Reply-To: <451547@nixpkgs.nixlore.dev>
References: <451547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451547/commits/143d240b9f88d83fa1976e237de9861a77ce0547
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/puccinialin/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/puccinialin/default.nix

diff --git a/pkgs/development/python-modules/puccinialin/default.nix b/pkgs/development/python-modules/puccinialin/default.nix
new file mode 100644
index 000000000000..6a8da4e0d0e5
--- /dev/null
+++ b/pkgs/development/python-modules/puccinialin/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchurl,
+  setuptools-rust,
+  hatchling,
+  cargo,
+  rustc,
+  httpx,
+  platformdirs,
+  tqdm,
+}:
+
+buildPythonPackage {
+  pname = "puccinialin";
+  version = "0.1.5";
+  format = "pyproject";
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/a5/1a/27a2a9ee534555c3bdccd04cdc63db17066e0bd6817e8540283d1c0a87a5/puccinialin-0.1.5.tar.gz";
+    hash = "sha256-u7ZkGmNX9wYWvSb8Ajeov23+GbKO/Qdn/yBYvzfD1gI=";
+  };
+  nativeBuildInputs = [
+    setuptools-rust
+    cargo
+    rustc
+    hatchling
+  ];
+  propagatedBuildInputs = [
+    httpx
+    platformdirs
+    tqdm
+  ];
+  pythonImportsCheck = [ "puccinialin" ];
+  meta = with lib; {
+    description = "Install rust into a temporary directory for boostrapping a rust-based build backend";
+    homepage = "https://github.com/messense/puccinialin-py";
+    license = licenses.mit;
+    maintainers = with maintainers; [ monk3yd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 475289b651b5..5e1f043cc91b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12361,6 +12361,8 @@ self: super: with self; {
 
   pubnubsub-handler = callPackage ../development/python-modules/pubnubsub-handler { };
 
+  puccinialin = callPackage ../development/python-modules/puccinialin { };
+
   pudb = callPackage ../development/python-modules/pudb { };
 
   pueblo = callPackage ../development/python-modules/pueblo { };
