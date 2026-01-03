From: "Squawkykaka" <squawkykaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nitrolaunch-cli-unwrapped: init at 0.29.0
Date: Sat, 03 Jan 2026 02:27:59 +0000
Message-ID: <476478.patch.a6d325dca43d@nixpkgs.nixlore.dev>
In-Reply-To: <476478@nixpkgs.nixlore.dev>
References: <476478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476478/commits/a6d325dca43dab6b3ce4eb7fe768225535846b2a
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nitrolaunch-cli-unwrapped/package.nix  | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ni/nitrolaunch-cli-unwrapped/package.nix

diff --git a/pkgs/by-name/ni/nitrolaunch-cli-unwrapped/package.nix b/pkgs/by-name/ni/nitrolaunch-cli-unwrapped/package.nix
new file mode 100644
index 000000000000..2ced500d5ee9
--- /dev/null
+++ b/pkgs/by-name/ni/nitrolaunch-cli-unwrapped/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nitrolaunch-cli";
+  version = "0.29.0";
+
+  src = fetchFromGitHub {
+    owner = "Nitrolaunch";
+    repo = "nitrolaunch";
+    tag = finalAttrs.version;
+    hash = "sha256-RUJmnSOQwrN/8KPQiJBER77RDHZIjVHrLgTB2V8wXPc=";
+  };
+
+  cargoHash = "sha256-ZkqitSl5vcHU4COYyCVIwWPS1JU4IRtIQ7O81r8gORU=";
+  buildType = "fast_release";
+
+  cargoBuildFlags = [
+    "--package"
+    "nitro_cli"
+  ];
+
+  meta = with lib; {
+    description = "Fast, extensible, and powerful Minecraft launcher";
+    homepage = "https://github.com/Nitrolaunch/nitrolaunch";
+    license = licenses.gpl3;
+    mainProgram = "nitro";
+    maintainers = with maintainers; [ squawkykaka ];
+  };
+})
