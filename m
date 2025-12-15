From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-scheduler-hook: init at 0.6.1
Date: Mon, 15 Dec 2025 20:17:10 +0000
Message-ID: <471136.patch.f3f77f13de9b@nixpkgs.nixlore.dev>
In-Reply-To: <471136@nixpkgs.nixlore.dev>
References: <471136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471136/commits/f3f77f13de9bf91f0dea331c71dc661fd0577fdc
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 .../by-name/ni/nix-scheduler-hook/package.nix | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-scheduler-hook/package.nix

diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
new file mode 100644
index 000000000000..a5135748dced
--- /dev/null
+++ b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
@@ -0,0 +1,83 @@
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  nix,
+  meson,
+  cmake,
+  ninja,
+  boost,
+  pkg-config,
+  nlohmann_json,
+  curl,
+  openpbs,
+  symlinkJoin,
+  slurm,
+}:
+let
+  restclient-cpp = fetchFromGitHub {
+    owner = "mrtazz";
+    repo = "restclient-cpp";
+    rev = "3356f816b161279cfbe318c45cb07c07fb8de6df";
+    hash = "sha256-9//KssNRD7OJFNFdXgzsu7rKP/Nlb4wtmBjfhOt2Vgw=";
+  };
+  slurmJoined = symlinkJoin {
+    name = "slurm";
+    paths = [
+      slurm
+      slurm.dev
+    ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "nix-scheduler-hook";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "lisanna-dettwyler";
+    repo = "nix-scheduler-hook";
+    tag = "v${version}";
+    hash = "sha256-pB42rjqkASgdYQJD9nPqFSM0JAUIko1FN4d0J52BUsc=";
+  };
+
+  sourceRoot = "source/src";
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    curl
+    nix.libs.nix-util
+    nix.libs.nix-store
+    nix.libs.nix-main
+    nlohmann_json
+    openpbs
+    slurmJoined
+  ];
+
+  postUnpack = ''
+    mkdir $sourceRoot/subprojects
+    cp -r ${restclient-cpp} $sourceRoot/subprojects/restclient-cpp
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv nsh $out/bin
+    mkdir -p $out/lib
+    mv subprojects/restclient-cpp/librestclient_cpp.so $out/lib
+  '';
+
+  meta = {
+    description = "Nix build hook that forwards builds to job schedulers";
+    homepage = "https://github.com/lisanna-dettwyler/nix-scheduler-hook";
+    license = lib.licenses.lgpl21;
+    mainProgram = "nsh";
+    maintainers = with lib.maintainers; [ lisanna-dettwyler ];
+    inherit (nix.meta) platforms;
+  };
+}
