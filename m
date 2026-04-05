From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfdeck: init at 0.3.0
Date: Sun, 05 Apr 2026 18:48:45 +0000
Message-ID: <507022.patch.9d6c20204eac@nixpkgs.nixlore.dev>
In-Reply-To: <507022@nixpkgs.nixlore.dev>
References: <507022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507022/commits/9d6c20204eacf4a3528445e7bc8d9da50e4d6825
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfdeck/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pe/perfdeck/package.nix

diff --git a/pkgs/by-name/pe/perfdeck/package.nix b/pkgs/by-name/pe/perfdeck/package.nix
new file mode 100644
index 000000000000..64433996cf4b
--- /dev/null
+++ b/pkgs/by-name/pe/perfdeck/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "perfdeck";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "sumant1122";
+    repo = "perfdeck";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-4yvM7OvDmisfuToilHpWwnw6SL2292Gz2E5xyKn0SAo=";
+  };
+
+  vendorHash = "sha256-JAQdK+j1JZLxs34j4TBX/ElBmXBuhp9GQUIbvHuHK/8=";
+  subPackages = [ "." ];
+  passthru.updateScript = nix-update-script { };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Modern, lightweight, and customizable TUI performance monitor";
+    mainProgram = "perfdeck";
+    homepage = "https://github.com/sumant1122/perfdeck";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ FKouhai ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
