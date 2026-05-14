From: "Thomas97460" <t.collet974@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quota-tracker: init at 0.1.35
Date: Thu, 14 May 2026 16:29:18 +0000
Message-ID: <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
In-Reply-To: <520142@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142/commits/902d10dd5229951ebcfc70e828ed53c9e2afb883
X-GitHub-Login: Thomas97460
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quota-tracker/package.nix | 77 +++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/qu/quota-tracker/package.nix

diff --git a/pkgs/by-name/qu/quota-tracker/package.nix b/pkgs/by-name/qu/quota-tracker/package.nix
new file mode 100644
index 000000000000..e54ecbaeb195
--- /dev/null
+++ b/pkgs/by-name/qu/quota-tracker/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "quota-tracker";
+  version = "0.1.35";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Thomas97460";
+    repo = "quota-tracker";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OMd9IPp68RpNixzgs51RHGYdryzp+cmrnavdkkHNOpc=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    fastapi
+    httpx
+    uvicorn
+    pydantic
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  postPatch = ''
+    rm -rf quota_tracker/frontend_dist
+    mkdir -p quota_tracker/frontend_dist
+    cp -r ${finalAttrs.passthru.frontend}/dist/* quota_tracker/frontend_dist/
+  '';
+
+  pythonImportsCheck = [ "quota_tracker" ];
+
+  passthru.frontend = buildNpmPackage {
+    pname = "${finalAttrs.pname}-frontend";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+    npmDepsHash = "sha256-CzfezurcDIJJxCDNb/+5+2r+tutqZ1pIEBSNRw1c/Qg=";
+    npmBuildScript = "build";
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r dist $out/dist
+      runHook postInstall
+    '';
+  };
+
+  meta = {
+    description = "Track token usage and quotas for Claude, Copilot, Codex, and Gemini";
+    homepage = "https://github.com/Thomas97460/quota-tracker";
+    license = lib.licenses.mit;
+    mainProgram = "quota-tracker";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Thomas97460 ];
+  };
+})
