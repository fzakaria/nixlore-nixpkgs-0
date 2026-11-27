From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] con-leche: init at 0-unstable-2026-10-05
Date: Fri, 27 Nov 2026 10:24:53 +0000
Message-ID: <594052.patch.1a3f30d82c3e@nixpkgs.nixlore.dev>
In-Reply-To: <594052@nixpkgs.nixlore.dev>
References: <594052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594052/commits/1a3f30d82c3ecfa262937c6530fd573302201b53
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/con-leche/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/co/con-leche/package.nix

diff --git a/pkgs/by-name/co/con-leche/package.nix b/pkgs/by-name/co/con-leche/package.nix
new file mode 100644
index 000000000000..13ff93d1baf3
--- /dev/null
+++ b/pkgs/by-name/co/con-leche/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  leanPackages,
+}:
+
+leanPackages.buildLakePackage (finalAttrs: {
+  pname = "con-leche";
+  version = "0-unstable-2026-10-05";
+
+  src = fetchFromGitHub {
+    owner = "leanprover";
+    repo = "con-leche";
+    # https://github.com/leanprover/lean4/blob/v{version}/src/CMakeLists.txt
+    rev = "67f04630d88718e81aa4d07ab64501f68f105398";
+    hash = "sha256-3tkuAcAeljQNY2D1CdukMDGdY/5a3nM96JKHHUPpyy8=";
+  };
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    lake test
+
+    runHook postCheck
+  '';
+
+  # bwrap: Can't mount on symlink destination
+  postInstall = ''
+    rm $out/bin/con-leche
+    ln $out/.lake/build/bin/con-leche -T $out/bin/con-leche
+  '';
+
+  meta = with lib; {
+    description = "External lean checker with a proof of consistency";
+    homepage = "https://github.com/leanprover/con-leche";
+    license = licenses.asl20;
+    mainProgram = "con-leche";
+    maintainers = with maintainers; [ stephen-huan ];
+  };
+})
