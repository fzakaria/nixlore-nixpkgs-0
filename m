From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swsim: init at 0-unstable-2026-05-02
Date: Tue, 11 Aug 2026 16:17:23 +0000
Message-ID: <551549.patch.51dc4e9aa07a@nixpkgs.nixlore.dev>
In-Reply-To: <551549@nixpkgs.nixlore.dev>
References: <551549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551549/commits/51dc4e9aa07aa98b094990d1e81487f3cd8151a5
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swsim/package.nix | 45 +++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sw/swsim/package.nix

diff --git a/pkgs/by-name/sw/swsim/package.nix b/pkgs/by-name/sw/swsim/package.nix
new file mode 100644
index 000000000000..dff8d1bb5e16
--- /dev/null
+++ b/pkgs/by-name/sw/swsim/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gcc,
+  cmake,
+  swicc,
+}:
+
+stdenv.mkDerivation {
+  pname = "swsim";
+  version = "0-unstable-2026-05-02";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tomasz-lisowski";
+    repo = "swsim";
+    rev = "281da8c63398ece9a5126cad969674f4f413ab63";
+    hash = "sha256-cfbd9YV3odbXZ1TsbgHaYEiCmFan86fdSGoKAe4HbGI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    gcc
+    cmake
+    swicc
+  ];
+
+  configurePhase = ''
+    make main-dbg
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -v ./build/swsim.elf $out/bin/swsim
+  '';
+
+  meta = {
+    description = "Software SIM card";
+    homepage = "https://github.com/tomasz-lisowski/swsim";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ felbinger ];
+    mainProgram = "swsim";
+  };
+}
