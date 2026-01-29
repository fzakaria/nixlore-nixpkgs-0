From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] sirit: init at 1.0.4
Date: Thu, 29 Jan 2026 17:50:14 +0000
Message-ID: <485097.patch.483afe5aa440@nixpkgs.nixlore.dev>
In-Reply-To: <485097@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097/commits/483afe5aa440f6bcb4d3039b66f34257425d5611
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sirit/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/si/sirit/package.nix

diff --git a/pkgs/by-name/si/sirit/package.nix b/pkgs/by-name/si/sirit/package.nix
new file mode 100644
index 000000000000..05d19cf15f18
--- /dev/null
+++ b/pkgs/by-name/si/sirit/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  spirv-headers,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sirit";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "eden-emulator";
+    repo = "sirit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ThyUaoVmnYz9eQ1a19BbLhqfOpPxRjSovBl2wvlfRoI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  buildInputs = [ spirv-headers ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SIRIT_USE_SYSTEM_SPIRV_HEADERS" true)
+  ];
+
+  meta = {
+    description = "Runtime SPIR-V assembler";
+    homepage = "https://github.com/eden-emulator/sirit";
+    license = with lib.licenses; [
+      agpl3Plus
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    platforms = lib.platforms.linux;
+  };
+})
