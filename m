From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmd-server: init at 0.13.0
Date: Sat, 27 Dec 2025 22:32:34 +0000
Message-ID: <474652.patch.082e5c895195@nixpkgs.nixlore.dev>
In-Reply-To: <474652@nixpkgs.nixlore.dev>
References: <474652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474652/commits/082e5c8951952dcfd3936f1068f53c60a89e3f1e
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmd-server/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fm/fmd-server/package.nix

diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
new file mode 100644
index 000000000000..824e4bf40cda
--- /dev/null
+++ b/pkgs/by-name/fm/fmd-server/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  nix-update-script,
+  versionCheckHook,
+}:
+let
+  version = "0.13.0";
+in
+buildGoModule {
+  pname = "fmd-server";
+  inherit version;
+  src = fetchFromGitLab {
+    owner = "fmd-foss";
+    repo = "fmd-server";
+    tag = "v${version}";
+    hash = "sha256-pIVsdoen45YWG/V8qW/DE/yet4o+8MqpVHgHh70Fty8=";
+  };
+
+  vendorHash = "sha256-d8QP6k7vEX0jBcpIMZymgOFYyKqGhND4Xa+mANg172s=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Server to communicate with the FindMyDevice app and save the latest (encrypted) location";
+    homepage = "https://fmd-foss.org/";
+    downloadPage = "https://gitlab.com/fmd-foss/fmd-server";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ j0hax ];
+    teams = [ lib.teams.ngi ];
+    mainProgram = "fmd-server";
+  };
+}
