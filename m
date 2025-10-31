From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexagonrpcd: init at 0.4.0
Date: Fri, 31 Oct 2025 06:44:14 +0000
Message-ID: <457174.patch.579f63db17f7@nixpkgs.nixlore.dev>
In-Reply-To: <457174@nixpkgs.nixlore.dev>
References: <457174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457174/commits/579f63db17f7f6eb1b19b9cf054518860342dc15
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/he/hexagonrpcd/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/he/hexagonrpcd/package.nix

diff --git a/pkgs/by-name/he/hexagonrpcd/package.nix b/pkgs/by-name/he/hexagonrpcd/package.nix
new file mode 100644
index 000000000000..67e2083bfd0e
--- /dev/null
+++ b/pkgs/by-name/he/hexagonrpcd/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  meson,
+  ninja,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hexagonrpcd";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "hexagonrpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OC6wXBCIW4XznWG0zzxRK3BzWMVK2Jq/gTL36sJV1PE=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Qualcomm HexagonFS daemon";
+    homepage = "https://github.com/linux-msm/hexagonrpc";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "hexagonrpcd";
+  };
+})
