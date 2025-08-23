From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziptools: init at 0.1.0
Date: Sat, 23 Aug 2025 00:35:23 +0000
Message-ID: <436029.patch.a745edae561d@nixpkgs.nixlore.dev>
In-Reply-To: <436029@nixpkgs.nixlore.dev>
References: <436029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436029/commits/a745edae561d14498e56739b7df4196774601485
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/ziptools/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/zi/ziptools/package.nix

diff --git a/pkgs/by-name/zi/ziptools/package.nix b/pkgs/by-name/zi/ziptools/package.nix
new file mode 100644
index 000000000000..92c4d34d716d
--- /dev/null
+++ b/pkgs/by-name/zi/ziptools/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  zig_0_15,
+  fetchFromGitHub,
+  installSymlinks ? true,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ziptools";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "RossComputerGuy";
+    repo = "ziptools";
+    tag = finalAttrs.version;
+    hash = "sha256-oxlqNYaHLylzSdmejzzfs8Csiza5CR27iFO0PCFEGZE=";
+  };
+
+  nativeBuildInputs = [
+    zig_0_15
+    zig_0_15.hook
+  ];
+
+  postInstall = lib.optionalString installSymlinks ''
+    ln -s $out/bin/ziptools $out/bin/zip
+    ln -s $out/bin/ziptools $out/bin/unzip
+  '';
+
+  meta = {
+    description = "Modern zip & unzip replacements";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    homepage = "https://github.com/RossComputerGuy/ziptools";
+    changelog = "https://github.com/RossComputerGuy/ziptools/commits/${finalAttrs.version}";
+  };
+})
