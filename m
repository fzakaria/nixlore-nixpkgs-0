From: "Aneesh Bhave" <aneesh1701@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpu-usage-waybar: init at 0.1.26
Date: Fri, 26 Dec 2025 04:24:43 +0000
Message-ID: <474242.patch.a2c4f19c0d13@nixpkgs.nixlore.dev>
In-Reply-To: <474242@nixpkgs.nixlore.dev>
References: <474242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474242/commits/a2c4f19c0d130a8561b05432a70c4540cb8483ec
X-GitHub-Login: nouritsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/polponline/gpu-usage-waybar
---
 pkgs/by-name/gp/gpu-usage-waybar/package.nix | 32 ++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpu-usage-waybar/package.nix

diff --git a/pkgs/by-name/gp/gpu-usage-waybar/package.nix b/pkgs/by-name/gp/gpu-usage-waybar/package.nix
new file mode 100644
index 000000000000..05fd665e9253
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-usage-waybar/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  autoAddDriverRunpath,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gpu-usage-waybar";
+  version = "0.1.26";
+
+  src = fetchFromGitHub {
+    owner = "PolpOnline";
+    repo = "gpu-usage-waybar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8kj5QQ7yknLct6PfVGz+TiSS6nmQPzDXt2LF0h1hMNE=";
+  };
+
+  cargoHash = "sha256-wGKMZDT+B/AD8onnfslnqKBFgqVJNo/idWKLZOiQb/c=";
+
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+  ];
+
+  meta = {
+    description = "Tool to display GPU usage in Waybar";
+    homepage = "https://github.com/PolpOnline/gpu-usage-waybar";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nouritsu ];
+    mainProgram = "gpu-usage-waybar";
+    platforms = lib.platforms.linux;
+  };
+})
