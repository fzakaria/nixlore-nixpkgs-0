From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pernosco-submit: init at 0-unstable-2025-10-04
Date: Tue, 20 Jan 2026 06:57:07 +0000
Message-ID: <481859.patch.7d2979d8c6de@nixpkgs.nixlore.dev>
In-Reply-To: <481859@nixpkgs.nixlore.dev>
References: <481859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481859/commits/7d2979d8c6de8aa7721008cf2dc61bd207ad2b58
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pernosco-submit/package.nix | 55 +++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/pe/pernosco-submit/package.nix

diff --git a/pkgs/by-name/pe/pernosco-submit/package.nix b/pkgs/by-name/pe/pernosco-submit/package.nix
new file mode 100644
index 000000000000..c5f4ec3a9d7f
--- /dev/null
+++ b/pkgs/by-name/pe/pernosco-submit/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+
+  python3,
+  awscli2,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pernosco-submit";
+  version = "0-unstable-2025-10-04";
+
+  src = fetchFromGitHub {
+    owner = "Pernosco";
+    repo = "pernosco-submit";
+    rev = "66f9a1680bd1a5358c60a39c1c8c4c6460f5c7bd";
+    hash = "sha256-4ehiU/8hPZMD8ElFnrE/EtW3pom9AcXWE5voCTvhGaw=";
+  };
+
+  buildInputs = [
+    python3
+    awscli2
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    # Copy pernosco-submit source code
+    mkdir -p $out/share
+    cp -r . $out/share/pernosco-submit
+
+    # Patch shebang & PATH
+    patchShebangs --host $out/share/pernosco-submit/pernosco-submit
+    makeWrapper $out/share/pernosco-submit/pernosco-submit $out/share/pernosco-submit/.pernosco-submit-wrapped \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
+
+    # Create a symlink
+    mkdir -p $out/bin
+    ln -s $out/share/pernosco-submit/.pernosco-submit-wrapped $out/bin/pernosco-submit
+  '';
+
+  meta = {
+    description = "Tool for submitting traces to Pernosco";
+    homepage = "https://github.com/Pernosco/pernosco-submit";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ haruki7049 ];
+    mainProgram = "pernosco-submit";
+  };
+})
