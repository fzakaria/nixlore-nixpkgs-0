From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] porting-advisor-for-graviton: init at 1.1.1
Date: Fri, 17 Jul 2026 12:55:14 +0000
Message-ID: <542937.patch.accb9be43e22@nixpkgs.nixlore.dev>
In-Reply-To: <542937@nixpkgs.nixlore.dev>
References: <542937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542937/commits/accb9be43e223016454ba7753d207c3b37397430
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 .../porting-advisor-for-graviton/package.nix  | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/po/porting-advisor-for-graviton/package.nix

diff --git a/pkgs/by-name/po/porting-advisor-for-graviton/package.nix b/pkgs/by-name/po/porting-advisor-for-graviton/package.nix
new file mode 100644
index 000000000000..8d93548d55d2
--- /dev/null
+++ b/pkgs/by-name/po/porting-advisor-for-graviton/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  versionCheckHook,
+}:
+
+let
+  inherit (python3.pkgs)
+    buildPythonApplication
+    jinja2
+    packaging
+    progressbar33
+    xlsxwriter
+    ;
+in
+buildPythonApplication (finalAttrs: {
+  pname = "porting-advisor-for-graviton";
+  version = "1.1.1";
+  format = "other"; # Only has a requirements.txt
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "porting-advisor-for-graviton";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-73XZXy9hCRFGHGAxjThLE5mAptQZpr1G/t1v2Fx3Bpg=";
+  };
+
+  dependencies = [
+    jinja2
+    packaging
+    progressbar33
+    xlsxwriter
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp src/porting-advisor.py $out/bin/porting-advisor-graviton
+    chmod +x $out/bin/porting-advisor-graviton
+
+    # Install the advisor Python package
+    mkdir -p $out/${python3.sitePackages}
+    cp -r src/advisor $out/${python3.sitePackages}/
+
+    runHook postInstall
+  '';
+
+  # This automatically wraps Python programs with the right environment
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "AWS Porting Advisor for Graviton helps customers assess and prepare their applications for migration to AWS Graviton processors";
+    homepage = "https://github.com/aws/porting-advisor-for-graviton";
+    changelog = "https://github.com/aws/porting-advisor-for-graviton/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jherland ];
+    mainProgram = "porting-advisor-graviton";
+    platforms = lib.platforms.linux;
+  };
+})
