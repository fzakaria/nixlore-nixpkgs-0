From: "Philipp Joram" <nixpkgs@phijor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] om: init at 0.1.6
Date: Fri, 08 May 2026 16:31:20 +0000
Message-ID: <518126.patch.e96c431da623@nixpkgs.nixlore.dev>
In-Reply-To: <518126@nixpkgs.nixlore.dev>
References: <518126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518126/commits/e96c431da6237052056725083b82a4411fc4bb08
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/om/package.nix | 39 ++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/om/om/package.nix

diff --git a/pkgs/by-name/om/om/package.nix b/pkgs/by-name/om/om/package.nix
new file mode 100644
index 000000000000..61f7b02ea840
--- /dev/null
+++ b/pkgs/by-name/om/om/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "om";
+  version = "0.1.6";
+
+  src = fetchFromCodeberg {
+    owner = "undltd";
+    repo = "om";
+    tag = finalAttrs.version;
+    hash = "sha256-hlGwpvEG0W6BwtdYkkz9I3BKO875B2+z0JYlVEw+OAc=";
+  };
+
+  cargoHash = "sha256-pO139mVjFAi0NgiUqpJM+hG99uxGFBD6rU+X8kflrh4=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Command line tool to conveniently mount, unmount, (un)lock and safely power off storage devices on Linux with as few keystrokes as possible";
+    homepage = "https://codeberg.org/undltd/om";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phijor ];
+    mainProgram = "om";
+    platforms = lib.platforms.linux;
+  };
+})
