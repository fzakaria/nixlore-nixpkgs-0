From: "Dmitry Voronin" <hi@voronind.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-parallel: init at 0-unstable-2025-12-06
Date: Fri, 10 Oct 2025 08:31:57 +0000
Message-ID: <450612.patch.c07ac46685e8@nixpkgs.nixlore.dev>
In-Reply-To: <450612@nixpkgs.nixlore.dev>
References: <450612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450612/commits/c07ac46685e85bb341cce4bef42b12af24cc2803
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-parallel/package.nix | 28 +++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/go/go-parallel/package.nix

diff --git a/pkgs/by-name/go/go-parallel/package.nix b/pkgs/by-name/go/go-parallel/package.nix
new file mode 100644
index 000000000000..00cd079aab96
--- /dev/null
+++ b/pkgs/by-name/go/go-parallel/package.nix
@@ -0,0 +1,28 @@
+{
+  buildGoModule,
+  fetchgit,
+  lib,
+  ...
+}:
+buildGoModule {
+  pname = "go-parallel";
+  version = "0-unstable-2025-12-06";
+  vendorHash = null;
+  src = fetchgit {
+    url = "https://git.voronind.com/voronind/par";
+    rev = "f7c6f2d381956ce51c33dccfb0e5755f15ad378b";
+    sha256 = "mK6z/7v/6NgSisX+BFzuRMJVHRCdiOH/lVLaWd0oAxg=";
+  };
+  postInstall = ''
+    install -D $src/completion.sh $out/share/bash-completion/completions/par
+    install -D $src/man.1 $out/share/man/man1/par.1
+  '';
+
+  meta = {
+    description = "CLI shell parallelisation tool written in Go";
+    homepage = "https://git.voronind.com/voronind/par";
+    license = lib.licenses.mit;
+    mainProgram = "par";
+    maintainers = with lib.maintainers; [ voronind ];
+  };
+}
