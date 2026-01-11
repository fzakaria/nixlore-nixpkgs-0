From: "offset---cyan" <offsetcyan@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rye-lang: init at 0.0.96
Date: Sun, 11 Jan 2026 17:04:33 +0000
Message-ID: <479093.patch.02950223e775@nixpkgs.nixlore.dev>
In-Reply-To: <479093@nixpkgs.nixlore.dev>
References: <479093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479093/commits/02950223e775cec89a4e902d929b3c1f4534b3b5
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/rye-lang/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ry/rye-lang/package.nix

diff --git a/pkgs/by-name/ry/rye-lang/package.nix b/pkgs/by-name/ry/rye-lang/package.nix
new file mode 100644
index 000000000000..28bb667b4d60
--- /dev/null
+++ b/pkgs/by-name/ry/rye-lang/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  bash,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "rye-lang";
+  version = "0.0.96";
+
+  src = fetchFromGitHub {
+    owner = "refaktor";
+    repo = "rye";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ef9tGx3u8lhy2k0VVBKGmmKPBBoW1mCi1lecj0Jyak8=";
+  };
+
+  vendorHash = "sha256-cmZ+3hQUHDkpex8H7pSdyFtMHyhwyur69CBS3CV/5rU=";
+
+  buildInputs = [
+    bash
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    go build -o $GOPATH/bin/rye
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    cd tests/
+    patchShebangs *
+    $GOPATH/bin/rye . test
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "High-level, dynamic programming language inspired by Rebol, Factor, Linux shells, and Go.";
+    homepage = "https://github.com/refaktor/rye";
+    license = lib.licenses.bsd3;
+    mainProgram = "rye";
+    maintainers = [ ];
+  };
+})
