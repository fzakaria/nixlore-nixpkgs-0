From: "Berke Enercan" <berkeenercan@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ytsub: init at 0.9.0
Date: Thu, 19 Mar 2026 01:06:04 +0000
Message-ID: <501188.patch.6c3a60c1da57@nixpkgs.nixlore.dev>
In-Reply-To: <501188@nixpkgs.nixlore.dev>
References: <501188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501188/commits/6c3a60c1da577d0ef10a315aaad6a4e840eba470
X-GitHub-Login: sarowish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytsub/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/yt/ytsub/package.nix

diff --git a/pkgs/by-name/yt/ytsub/package.nix b/pkgs/by-name/yt/ytsub/package.nix
new file mode 100644
index 000000000000..58ea052b356e
--- /dev/null
+++ b/pkgs/by-name/yt/ytsub/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ytsub";
+  version = "0.9.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sarowish";
+    repo = "ytsub";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6qPNSkUAj11Rut/Wx724UsFdRLwZh2Z+ZC7837CeNeQ=";
+  };
+
+  cargoHash = "sha256-RHOG43LTI3K0VzEpGsdSKheL1fjIZ1TyB6FCgoInUm8=";
+
+  buildInputs = [ sqlite ];
+
+  meta = {
+    description = "Subscriptions only TUI Youtube client";
+    homepage = "https://github.com/sarowish/ytsub";
+    changelog = "https://github.com/sarowish/ytsub/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sarowish ];
+    mainProgram = "ytsub";
+  };
+})
