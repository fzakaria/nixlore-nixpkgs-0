From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gowrap: init at 1.4.3
Date: Mon, 12 Oct 2026 07:02:17 +0000
Message-ID: <573083.patch.0523f3863acf@nixpkgs.nixlore.dev>
In-Reply-To: <573083@nixpkgs.nixlore.dev>
References: <573083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573083/commits/0523f3863acf024bad0fa5d849e032c10be55a6a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New build-dep for opencloud.
---
 pkgs/by-name/go/gowrap/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/go/gowrap/package.nix

diff --git a/pkgs/by-name/go/gowrap/package.nix b/pkgs/by-name/go/gowrap/package.nix
new file mode 100644
index 000000000000..366e1bfbd37d
--- /dev/null
+++ b/pkgs/by-name/go/gowrap/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gowrap";
+  version = "1.4.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hexdigest";
+    repo = "gowrap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VIb1jxoLKDUXcm7SK0AlEF7+rR0Tsry0vMdU8KBp0cU=";
+  };
+
+  vendorHash = "sha256-mjz+nJNl3csr/gAw7aF6D/phESZvqR4uXyGuOCXeKlA=";
+
+  subPackages = [ "cmd/gowrap" ];
+
+  ldflags = [
+    "-X=github.com/hexdigest/gowrap.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GoWrap is a command line tool for generating decorators for Go interfaces";
+    homepage = "https://github.com/hexdigest/gowrap";
+    changelog = "https://github.com/hexdigest/gowrap/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "gowrap";
+  };
+})
