From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfenv: init at 3.0.0
Date: Wed, 01 Apr 2026 10:35:56 +0000
Message-ID: <505660.patch.22ea9286c5a2@nixpkgs.nixlore.dev>
In-Reply-To: <505660@nixpkgs.nixlore.dev>
References: <505660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505660/commits/22ea9286c5a2d996557e10bc321fe0283e87a9ac
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/tf/tfenv/package.nix | 76 +++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/tf/tfenv/package.nix

diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
new file mode 100644
index 000000000000..735853aacc08
--- /dev/null
+++ b/pkgs/by-name/tf/tfenv/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  unzip,
+  curl,
+  gnugrep,
+  gnused,
+  gawk,
+  coreutils,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tfenv";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "tfutils";
+    repo = "tfenv";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-2Fpaj/UQDE7PNFX9GNr4tygvKmm/X0yWVVerJ+Y6eks=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib $out/libexec $out/share
+
+    cp -r lib/* $out/lib/
+    cp -r libexec/* $out/libexec/
+    cp -r share/* $out/share/
+
+    install -m0644 CHANGELOG.md $out/CHANGELOG.md
+
+    install -m0755 bin/tfenv $out/bin/tfenv
+    install -m0755 bin/terraform $out/bin/terraform
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for f in $out/bin/* $out/libexec/*; do
+      [ -f "$f" ] || continue
+      wrapProgram "$f" \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            unzip
+            curl
+            gnugrep
+            gnused
+            gawk
+            coreutils
+          ]
+        }"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terraform version manager";
+    homepage = "https://github.com/tfutils/tfenv";
+    changelog = "https://github.com/tfutils/tfenv/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaynetik ];
+    mainProgram = "tfenv";
+    platforms = lib.platforms.unix;
+  };
+})
