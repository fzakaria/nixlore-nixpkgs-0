From: "smayzy" <smayzy@smayzy.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonhax: init at 1.0.5
Date: Sun, 19 Apr 2026 15:54:24 +0000
Message-ID: <511472.patch.d537d3140176@nixpkgs.nixlore.dev>
In-Reply-To: <511472@nixpkgs.nixlore.dev>
References: <511472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511472/commits/d537d31401765a8b8126cb31ed5a68988ee1e90e
X-GitHub-Login: Smayzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonhax/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pr/protonhax/package.nix

diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
new file mode 100644
index 000000000000..25be9626c1b9
--- /dev/null
+++ b/pkgs/by-name/pr/protonhax/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation rec {
+  pname = "protonhax";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "jcnils";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-5G4MCWuaF/adSc9kpW/4oDWFFRpviTKMXYAuT2sFf9w=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp protonhax $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Tool to help running other programs (i.e. Cheat Engine) inside Steam's proton";
+    homepage = "https://github.com/jcnils/protonhax";
+    changelog = "https://github.com/jcnils/protonhax/releases/tag/v${finalAttrs.version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ smayzy ];
+    mainProgram = "protonhax";
+  };
+}
