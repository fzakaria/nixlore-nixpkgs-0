From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zat: init at 0.5.3
Date: Sat, 11 Apr 2026 13:20:21 +0000
Message-ID: <508969.patch.8f8461200016@nixpkgs.nixlore.dev>
In-Reply-To: <508969@nixpkgs.nixlore.dev>
References: <508969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508969/commits/8f84612000162cb81025ceae990d3d7697e428b1
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zat/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/za/zat/package.nix

diff --git a/pkgs/by-name/za/zat/package.nix b/pkgs/by-name/za/zat/package.nix
new file mode 100644
index 000000000000..3ba06969cc60
--- /dev/null
+++ b/pkgs/by-name/za/zat/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zat";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "bglgwyng";
+    repo = "zat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B/DT8hdtOds9d/od5QInuRu5rBprxzJOfbuj3LkGCvk=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-VSu68KPkoOLyva+A3+TtdTg48xZg0LNenMq+z9xoAVU=";
+
+  meta = {
+    description = "Cat files and directories with code outline for LLM coding agents";
+    homepage = "https://github.com/bglgwyng/zat";
+    changelog = "https://github.com/bglgwyng/zat/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ zimbatm ];
+    mainProgram = "zat";
+  };
+})
