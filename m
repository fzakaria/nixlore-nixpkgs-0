From: "emo-mruczek" <krokcia1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prideflag: init at 1.0
Date: Fri, 25 Sep 2026 08:54:19 +0000
Message-ID: <566770.patch.738953713c09@nixpkgs.nixlore.dev>
In-Reply-To: <566770@nixpkgs.nixlore.dev>
References: <566770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566770/commits/738953713c0901dd77dfafd96cb2b083fd8a4e04
X-GitHub-Login: emo-mruczek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prideflag/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pr/prideflag/package.nix

diff --git a/pkgs/by-name/pr/prideflag/package.nix b/pkgs/by-name/pr/prideflag/package.nix
new file mode 100644
index 000000000000..793752a2fefd
--- /dev/null
+++ b/pkgs/by-name/pr/prideflag/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "prideflag";
+  version = "0-unstable-2022-08-10";
+
+  src = fetchFromGitHub {
+    owner = "CharlotteCross1998";
+    repo = "prideflags";
+    rev = "968fd9a89b67bd1675da86ef955e728f828a6060";
+    hash = "sha256-jiA9c+8VkaULLAFFrK+XF3VV/bRoKFm37iA9H3ZmZRA=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 prideflag "$out/bin/prideflag"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Print pride flags on the terminal!";
+    homepage = "https://github.com/CharlotteCross1998/prideflags";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emo-mruczek ];
+    mainProgram = "prideflag";
+  };
+}
