From: "Chlorine" <dev@chlo.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxgw-bright: init at 5.527
Date: Mon, 20 Oct 2025 01:45:22 +0000
Message-ID: <453679.patch.c75968247547@nixpkgs.nixlore.dev>
In-Reply-To: <453679@nixpkgs.nixlore.dev>
References: <453679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453679/commits/c75968247547748fb44437463187d1739fd0c802
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-bright/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/lx/lxgw-bright/package.nix

diff --git a/pkgs/by-name/lx/lxgw-bright/package.nix b/pkgs/by-name/lx/lxgw-bright/package.nix
new file mode 100644
index 000000000000..eb207346a3e3
--- /dev/null
+++ b/pkgs/by-name/lx/lxgw-bright/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+let
+  pname = "lxgw-bright";
+  version = "5.527";
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "lxgw";
+    repo = "LxgwBright";
+    rev = "v${version}";
+    hash = "sha256-c03ZG1j5CyMQx8wJB2jhjCT/+I4jKKfwqt9wt0hMnTE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 LXGWBright/*.ttf -t $out/share/fonts/truetype
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/lxgw/LxgwBright";
+    description = "A merged font of Ysabeau and LXGW WenKai.";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = [ ];
+  };
+}
