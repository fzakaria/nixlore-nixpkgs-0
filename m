From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingr: init at 0.3.0
Date: Mon, 11 May 2026 09:38:55 +0000
Message-ID: <518989.patch.953e9bf43e85@nixpkgs.nixlore.dev>
In-Reply-To: <518989@nixpkgs.nixlore.dev>
References: <518989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518989/commits/953e9bf43e8543977c681925956ba6ec63a9da28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to ping multiple hosts

https://github.com/cybrly/pingr
---
 pkgs/by-name/pi/pingr/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pi/pingr/package.nix

diff --git a/pkgs/by-name/pi/pingr/package.nix b/pkgs/by-name/pi/pingr/package.nix
new file mode 100644
index 000000000000..4b836e35f84a
--- /dev/null
+++ b/pkgs/by-name/pi/pingr/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pingr";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "cybrly";
+    repo = "pingr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q4Qu2Gf6hDNwY9B0dqRJPLtbuHMgwgyauzz13Vk9rOk=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-HlMo1RYPi9GyV1WEcCrWepJLDMfsLSMgokinDwIJXuc=";
+
+  meta = {
+    description = "Tool to ping multiple hosts";
+    homepage = "https://github.com/cybrly/pingr";
+    changelog = "https://github.com/cybrly/pingr/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "pingr";
+  };
+})
