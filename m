From: "Sirenfal" <avosirenfal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] publicsuffix-list-dafsa: init at 0-unstable-2026-03-26
Date: Sat, 17 Oct 2026 04:45:47 +0000
Message-ID: <575126.patch.7300e4e3e7e4@nixpkgs.nixlore.dev>
In-Reply-To: <575126@nixpkgs.nixlore.dev>
References: <575126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575126/commits/7300e4e3e7e4937162ed230c5a22be1b25a6152c
X-GitHub-Login: avosirenfal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pu/publicsuffix-list-dafsa/package.nix    | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pu/publicsuffix-list-dafsa/package.nix

diff --git a/pkgs/by-name/pu/publicsuffix-list-dafsa/package.nix b/pkgs/by-name/pu/publicsuffix-list-dafsa/package.nix
new file mode 100644
index 000000000000..4045495ad325
--- /dev/null
+++ b/pkgs/by-name/pu/publicsuffix-list-dafsa/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenvNoCC,
+  lzip,
+  python3,
+  libpsl,
+  publicsuffix-list,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "publicsuffix-list-dafsa";
+  inherit (publicsuffix-list) version;
+
+  inherit (libpsl) src;
+
+  dontConfigure = true;
+  dontUpdateAutotoolsGnuConfigScripts = true;
+
+  nativeBuildInputs = [
+    lzip
+    python3
+  ];
+
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    python3 src/psl-make-dafsa --output-format=binary \
+      ${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat \
+      public_suffix_list.dafsa
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0444 public_suffix_list.dafsa -t $out/share/publicsuffix
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ libpsl ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    psl --load-psl-file $out/share/publicsuffix/public_suffix_list.dafsa co.uk | grep -F 'co.uk: 1'
+
+    runHook postInstallCheck
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Public suffix list compiled to libpsl's binary DAFSA format";
+    inherit (publicsuffix-list.meta) homepage license platforms;
+    maintainers = [ ];
+  };
+}
