From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hii: init at 1.1.5
Date: Tue, 02 Sep 2025 15:45:44 +0000
Message-ID: <439604.patch.b8f97fc431dd@nixpkgs.nixlore.dev>
In-Reply-To: <439604@nixpkgs.nixlore.dev>
References: <439604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439604/commits/b8f97fc431dda5128fafad183def2a4a1e497efa
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 pkgs/by-name/hi/hii/package.nix | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/hi/hii/package.nix

diff --git a/pkgs/by-name/hi/hii/package.nix b/pkgs/by-name/hi/hii/package.nix
new file mode 100644
index 000000000000..45041349a921
--- /dev/null
+++ b/pkgs/by-name/hi/hii/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+}:
+
+buildGoModule {
+  pname = "hii";
+  version = "1.1.5-unstable-2025-08-03";
+
+  src = fetchFromGitHub {
+    owner = "nmeum";
+    repo = "hii";
+    rev = "6c07f4955a85eb32fcc0589238d5a00c1a8722f2";
+    sha256 = "sha256-CXpN57T+o5MPoUxwL48GfEedz05TK8+jPFgdSIdqk+8=";
+  };
+
+  vendorHash = "sha256-lN/ESmpS8K0eC21F5RUbMN35I9b4uBE86CgAnhF1+VA=";
+
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage hii.1 hii.5
+    install -Dm644 README.md $doc/share/doc/hii/README.md
+  '';
+
+  meta = {
+    homepage = "https://github.com/nmeum/hii/";
+    license = lib.licenses.gpl3Only;
+    description = "A file-based IRC client inspired by ii";
+    mainProgram = "hii";
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.sternenseemann ];
+  };
+}
