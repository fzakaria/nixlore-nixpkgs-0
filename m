From: "smayzy" <smayzy@smayzy.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonhax: init at 1.0.5
Date: Sun, 19 Apr 2026 16:09:43 +0000
Message-ID: <511478.patch.f72d38f1c416@nixpkgs.nixlore.dev>
In-Reply-To: <511478@nixpkgs.nixlore.dev>
References: <511478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511478/commits/f72d38f1c416dfb87c19dacd2cf109073779936d
X-GitHub-Login: Smayzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonhax/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pr/protonhax/package.nix

diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
new file mode 100644
index 000000000000..c8035dcb6b6f
--- /dev/null
+++ b/pkgs/by-name/pr/protonhax/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "protonhax";
+  version = "1.0.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jcnils";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    sha256 = "sha256-5G4MCWuaF/adSc9kpW/4oDWFFRpviTKMXYAuT2sFf9w=";
+  };
+
+  patchPhase = ''
+    patchShebangs protonhax
+  '';
+
+  installPhase = ''
+    install -Dm755 protonhax $out/bin/protonhax
+  '';
+
+  meta = with lib; {
+    description = "Tool to help running other programs (i.e. Cheat Engine) inside Steam's proton";
+    homepage = "https://github.com/jcnils/protonhax";
+    changelog = "https://github.com/jcnils/protonhax/releases/tag/${finalAttrs.version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ smayzy ];
+    mainProgram = "protonhax";
+  };
+})
