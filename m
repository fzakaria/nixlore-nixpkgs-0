From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] soularr: init at 1.2.2
Date: Mon, 25 May 2026 21:08:37 +0000
Message-ID: <524201.patch.47a65b81a989@nixpkgs.nixlore.dev>
In-Reply-To: <524201@nixpkgs.nixlore.dev>
References: <524201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524201/commits/47a65b81a9897e52f5d3f08c29f6193bcda0bdad
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Hugo Renard <hugo.renard@protonmail.com>
---
 pkgs/by-name/so/soularr/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/so/soularr/package.nix

diff --git a/pkgs/by-name/so/soularr/package.nix b/pkgs/by-name/so/soularr/package.nix
new file mode 100644
index 000000000000..b576bb16da77
--- /dev/null
+++ b/pkgs/by-name/so/soularr/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  python3Packages,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "soularr";
+  version = "1.2.2";
+  pyproject = false;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mrusse";
+    repo = "soularr";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-gtz99+DiFjJZuq54qo5C+5Exx++S+ePzldgDM9NHAOA=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dependencies = with python3Packages; [
+    music-tag
+    pyarr
+    slskd-api
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mv soularr{.py,}
+    installBin soularr
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python script that connects Lidarr with Soulseek";
+    homepage = "https://soularr.net/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hougo ];
+    mainProgram = "soularr";
+  };
+})
