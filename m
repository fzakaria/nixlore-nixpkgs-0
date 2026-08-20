From: "ElSebas41" <achavezaiquipa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] native-sdk: init at 0.9.5
Date: Thu, 20 Aug 2026 04:48:58 +0000
Message-ID: <554593.patch.26c54e962ed9@nixpkgs.nixlore.dev>
In-Reply-To: <554593@nixpkgs.nixlore.dev>
References: <554593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554593/commits/26c54e962ed9be3ccdd796a2957701ffc5110e1b
X-GitHub-Login: ElSebas41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/native-sdk/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/na/native-sdk/package.nix

diff --git a/pkgs/by-name/na/native-sdk/package.nix b/pkgs/by-name/na/native-sdk/package.nix
new file mode 100644
index 000000000000..53f1d400dcd0
--- /dev/null
+++ b/pkgs/by-name/na/native-sdk/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "native-sdk";
+  version = "0.9.5";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vercel-labs";
+    repo = "native";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-N2HIkXvCtmju6ELTB/toiC0daMP5CS/YVrGRqQpBr4M=";
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r $src/* $out/
+  '';
+
+  meta = {
+    description = "Toolkit for building native desktop apps";
+    homepage = "https://native-sdk.dev";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ElSebas41 ];
+  };
+})
