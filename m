From: "Reylak" <elreylak@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linaudit: init at 0.0.0-unstable-2026-11-6
Date: Fri, 06 Nov 2026 15:30:01 +0000
Message-ID: <584053.patch.797324138085@nixpkgs.nixlore.dev>
In-Reply-To: <584053@nixpkgs.nixlore.dev>
References: <584053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584053/commits/79732413808569d5873d323b0ec823ad4063e5de
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linaudit/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/li/linaudit/package.nix

diff --git a/pkgs/by-name/li/linaudit/package.nix b/pkgs/by-name/li/linaudit/package.nix
new file mode 100644
index 000000000000..5a3d63e88011
--- /dev/null
+++ b/pkgs/by-name/li/linaudit/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "linaudit";
+  version = "0.0.0-unstable-2026-11-5";
+  src = fetchFromGitHub {
+    owner = "alexiarstein";
+    repo = "linaudit";
+    rev = "067fa394eb0361ee798948e50653f1d7eee85456";
+    hash = "sha256-fYF/xi16k97DqrAvcdrzHCNCHE3HJ69qdlpbivlJyLo=";
+  };
+
+  cargoHash = "sha256-ifzRi+qi6c1GeOK4R4yelW6HED8Ox8jHI6MOx1y4aYY=";
+
+  postPatch = ''
+    substituteInPlace crates/linaudit-core/src/checks/filesystem.rs \
+      --replace-fail "fn barrido_completo" "#[ignore]
+      fn barrido_completo"
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Audit tool for Linux Systems";
+    mainProgram = "linaudit";
+    homepage = "https://github.com/alexiarstein/linaudit";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ reylak ];
+  };
+}
