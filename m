From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openspeedrun: init at 0.3.3
Date: Tue, 30 Sep 2025 15:40:07 +0000
Message-ID: <447503.patch.7e310754ceda@nixpkgs.nixlore.dev>
In-Reply-To: <447503@nixpkgs.nixlore.dev>
References: <447503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447503/commits/7e310754cedad9054669ab8fa9d8ab6c58e2eee7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openspeedrun/package.nix | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/op/openspeedrun/package.nix

diff --git a/pkgs/by-name/op/openspeedrun/package.nix b/pkgs/by-name/op/openspeedrun/package.nix
new file mode 100644
index 000000000000..468a3b199b5b
--- /dev/null
+++ b/pkgs/by-name/op/openspeedrun/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  wayland,
+  libxkbcommon,
+  libGL,
+  autoPatchelfHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openspeedrun";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "SrWither";
+    repo = "OpenSpeedRun";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EZPApXUVhsaOYa6CnpR8IWeEoHEl89KJGGoBOYFqBV0=";
+  };
+
+  cargoHash = "sha256-WzsLEfDZpjpUrbyPOr5QUkTMrlAJoC9Rej5BMOKF7OM=";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  runtimeDependencies = [
+    wayland
+    libxkbcommon
+    libGL
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    "libgcc_s.so.1"
+  ];
+
+  meta = {
+    changelog = "https://github.com/SrWither/OpenSpeedRun/releases/tag/v${finalAttrs.version}";
+    description = "Modern and minimalistic open-source speedrun timer";
+    homepage = "https://github.com/SrWither/OpenSpeedRun";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.pyrox0 ];
+    mainProgram = "openspeedrun";
+  };
+})
