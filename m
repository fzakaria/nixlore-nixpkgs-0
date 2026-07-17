From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 17:55:19 +0000
Message-ID: <543008.patch.a4952026d240@nixpkgs.nixlore.dev>
In-Reply-To: <543008@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008/commits/a4952026d240b18ffc5503c9b481aac861fbe35b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npc/package.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/np/npc/package.nix

diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
new file mode 100644
index 000000000000..2db793cf7b82
--- /dev/null
+++ b/pkgs/by-name/np/npc/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  nix,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "npc";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "samestep";
+    repo = "npc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qgg1WwxcpqxmK+xchIWbGQ/EXUJdYje9++CziTFnmtA=";
+  };
+
+  cargoHash = "sha256-cxkVBKqFmlHjUrmx2jbGmGgrrZLpVmi/o6HzDKckudQ=";
+
+  env = {
+    GIT_BIN = lib.getExe git;
+    NIX_BIN = lib.getExe nix;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nixpkgs channel history CLI";
+    homepage = "https://github.com/samestep/npc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      samestep
+      me-and
+    ];
+  };
+})
