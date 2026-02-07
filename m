From: "Josef Hofer" <me@jhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] helm-schema-gen: init at 0.20.2
Date: Sat, 07 Feb 2026 12:40:37 +0000
Message-ID: <487946.patch.d4b3d2d68077@nixpkgs.nixlore.dev>
In-Reply-To: <487946@nixpkgs.nixlore.dev>
References: <487946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487946/commits/d4b3d2d68077332c5dec31ed9655810f91a8f5f1
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helm-schema-gen/package.nix | 63 +++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/he/helm-schema-gen/package.nix

diff --git a/pkgs/by-name/he/helm-schema-gen/package.nix b/pkgs/by-name/he/helm-schema-gen/package.nix
new file mode 100644
index 000000000000..698e6fdf2790
--- /dev/null
+++ b/pkgs/by-name/he/helm-schema-gen/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "helm-schema-gen";
+  version = "0.23.2";
+
+  src = fetchFromGitHub {
+    owner = "dadav";
+    repo = "helm-schema";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-stOu9UOp+QvMifYdXMoet2DWSAEsJYQzgfdVJH1i+L0=";
+  };
+
+  vendorHash = "sha256-I05Pe9dkhj28YxUFVsVw1DKMG4pqyYI1VF1E/Hbv1Es=";
+
+  subPackages = [ "cmd/helm-schema" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postPatch = ''
+    sed -i '/^hooks:/,+2 d' plugin.yaml
+  '';
+
+  postInstall = ''
+    install -dm755 $out/helm-schema-gen
+    mv $out/bin $out/helm-schema-gen/
+    install -m644 -Dt $out/helm-schema-gen plugin.yaml
+
+    mkdir -p $out/bin
+    ln -s $out/helm-schema-gen/bin/helm-schema $out/bin/helm-schema-gen
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/helm-schema-gen";
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for generating JSON schemas from Helm chart values";
+    longDescription = ''
+      Helm plugin and standalone tool that generates JSON schemas from Helm
+      chart values. Supports custom annotations, dependency handling, and
+      helm-docs compatibility. Enables IDE validation and autocomplete for
+      Helm values files.
+    '';
+    homepage = "https://github.com/dadav/helm-schema";
+    changelog = "https://github.com/dadav/helm-schema/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ojsef39 ];
+    mainProgram = "helm-schema-gen";
+  };
+})
