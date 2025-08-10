From: "Parrot7483" <parrot7483@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar-module-pomodoro: init at 0-unstable-2025-07-28
Date: Sun, 10 Aug 2025 13:12:52 +0000
Message-ID: <432523.patch.21c82ffac233@nixpkgs.nixlore.dev>
In-Reply-To: <432523@nixpkgs.nixlore.dev>
References: <432523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432523/commits/21c82ffac2334f4b63e0b900e34c23cf83c35ae1
X-GitHub-Login: parrot7483
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/waybar-module-pomodoro/package.nix     | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/wa/waybar-module-pomodoro/package.nix

diff --git a/pkgs/by-name/wa/waybar-module-pomodoro/package.nix b/pkgs/by-name/wa/waybar-module-pomodoro/package.nix
new file mode 100644
index 000000000000..1f4482fcb0b4
--- /dev/null
+++ b/pkgs/by-name/wa/waybar-module-pomodoro/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "waybar-module-pomodoro";
+  version = "0-unstable-2025-07-28";
+
+  src = fetchFromGitHub {
+    owner = "Andeskjerf";
+    repo = "waybar-module-pomodoro";
+    rev = "b5e5d9b83906bd3a40f4c1d118cdb1d40884a9ad";
+    hash = "sha256-BF7JqDIVDLX66VE/yKmb758rXnfb1rv/4hwzf3i0v5g=";
+  };
+
+  cargoHash = "sha256-N1xuKml9cRDix0SOVBKJydTN35EKk+ohnXhInsMG3HY=";
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  meta = {
+    description = "Pomodoro timer intended for Waybar";
+    homepage = "https://github.com/Andeskjerf/waybar-module-pomodoro";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.parrot7483 ];
+  };
+})
