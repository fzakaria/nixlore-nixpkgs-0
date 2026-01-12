From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvma: init at 9.8.94
Date: Mon, 12 Jan 2026 11:38:20 +0000
Message-ID: <479316.patch.5b14725aa263@nixpkgs.nixlore.dev>
In-Reply-To: <479316@nixpkgs.nixlore.dev>
References: <479316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479316/commits/5b14725aa263b2718e5a126d7b2f5593960200cf
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux user space library for network socket acceleration based on RDMA
compatible network adaptors

https://github.com/Mellanox/libvma
---
 pkgs/by-name/li/libvma/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/li/libvma/package.nix

diff --git a/pkgs/by-name/li/libvma/package.nix b/pkgs/by-name/li/libvma/package.nix
new file mode 100644
index 000000000000..a5b43804b5ba
--- /dev/null
+++ b/pkgs/by-name/li/libvma/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  pkg-config,
+  autoreconfHook,
+  rdma-core,
+  libnl,
+  libcap,
+  fetchFromGitHub,
+  stdenv,
+  ...
+}:
+stdenv.mkDerivation rec {
+  pname = src.repo;
+  version = src.rev;
+  src = fetchFromGitHub {
+    repo = "libvma";
+    owner = "Mellanox";
+    rev = "9.8.84";
+    hash = "sha256-vm9yeoW65HdkzGhoV9cdNf7sEIgloxFNXM/Bqfp7als=";
+  };
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    rdma-core
+    libnl
+    libcap
+  ];
+  meta = {
+    description = "Linux user space library for network socket acceleration based on RDMA compatible network adaptors";
+    homepage = "https://github.com/${src.owner}/${src.repo}/tree/${src.rev}";
+    maintainers = [ lib.maintainers.birdee ];
+  };
+}
