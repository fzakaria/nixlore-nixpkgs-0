From: "TudbuT" <forge-public@mail.tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edname: init at 1.0.1
Date: Mon, 08 Dec 2025 18:32:10 +0000
Message-ID: <469057.patch.7ef190d14649@nixpkgs.nixlore.dev>
In-Reply-To: <469057@nixpkgs.nixlore.dev>
References: <469057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469057/commits/7ef190d1464987c41f6852e78bcc9a7600c16aed
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edname/package.nix | 41 ++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ed/edname/package.nix

diff --git a/pkgs/by-name/ed/edname/package.nix b/pkgs/by-name/ed/edname/package.nix
new file mode 100644
index 000000000000..f1f3c46f6137
--- /dev/null
+++ b/pkgs/by-name/ed/edname/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  coreutils,
+  lib,
+  fetchFromGitea,
+  makeWrapper,
+}:
+stdenv.mkDerivation {
+
+  pname = "edname";
+  version = "1.0.1";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  src = fetchFromGitea {
+    domain = "git.tudbut.de";
+    owner = "TudbuT";
+    repo = "edname";
+    rev = "v1.0.1";
+    hash = "sha256-Bj7c18O+Z64KlpTNG3FvR17YM2GsTOUyFuapUyhgZ6M=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp edname.sh "$out/bin/edname"
+    wrapProgram "$out/bin/edname" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          coreutils
+        ]
+      }"
+  '';
+
+  meta = with lib; {
+    description = "Mass renamer using $EDITOR";
+    license = licenses.mit;
+    maintainers = [ maintainers.tudbut ];
+    homepage = "https://git.tudbut.de/TudbuT/edname";
+    mainProgram = "edname";
+  };
+}
