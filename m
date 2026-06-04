From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beadwork: init at 0.13.0
Date: Thu, 04 Jun 2026 11:43:04 +0000
Message-ID: <527933.patch.dd0dd65b6fd6@nixpkgs.nixlore.dev>
In-Reply-To: <527933@nixpkgs.nixlore.dev>
References: <527933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527933/commits/dd0dd65b6fd65eca686726d4ae6578ab706e8535
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aec406895523ccde39e394b951a2d7cd3010a82b)
---
 pkgs/by-name/be/beadwork/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/be/beadwork/package.nix

diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix
new file mode 100644
index 000000000000..6fd756f45749
--- /dev/null
+++ b/pkgs/by-name/be/beadwork/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "beadwork";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "jallum";
+    repo = "beadwork";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-SuIQygsd/X8khQ1+S/af5haREBxsznFfcefLwsJRv/g=";
+  };
+
+  vendorHash = "sha256-LjqZSI7F3C8GyNrPK/BwG9QTmNg89hFAvhUuBjmbHTU=";
+
+  subPackages = [ "cmd/bw" ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    versionCheckHook
+  ];
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  preCheck = ''
+    export HOME="$TMPDIR"
+    git config --global user.email "test@test.com"
+    git config --global user.name "Test"
+    git config --global init.defaultBranch main
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Git-native work management for AI coding agents";
+    homepage = "https://github.com/jallum/beadwork";
+    license = licenses.mit;
+    mainProgram = "bw";
+    maintainers = with lib.maintainers; [ munksgaard ];
+  };
+
+  __structuredAttrs = true;
+})
