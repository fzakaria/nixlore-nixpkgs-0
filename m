From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] policyserv: init at 1.8.1
Date: Wed, 09 Dec 2026 16:31:37 +0000
Message-ID: <599908.patch.c0972202236e@nixpkgs.nixlore.dev>
In-Reply-To: <599908@nixpkgs.nixlore.dev>
References: <599908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599908/commits/c0972202236e5d9791778838fc9e9699b8bfc69f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSC4284 policy server implementation for Matrix.

(cherry picked from commit e8eb435a570eebfffb42d1d8c98db8603303679e)
---
 pkgs/by-name/po/policyserv/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/po/policyserv/package.nix

diff --git a/pkgs/by-name/po/policyserv/package.nix b/pkgs/by-name/po/policyserv/package.nix
new file mode 100644
index 000000000000..97dc122b3644
--- /dev/null
+++ b/pkgs/by-name/po/policyserv/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "policyserv";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "matrix-org";
+    repo = "policyserv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eQ+L6g4uWJa8RSETtfjq8UCGbLWCYZg4cxjKx9qO7Vo=";
+  };
+
+  vendorHash = "sha256-5mkqNUkAgBvikqCwodr8b91IPZmTg4jcgfCBToJ4i8A=";
+
+  subPackages = [ "cmd/..." ];
+
+  ldflags = [ "-s" ];
+
+  postInstall = ''
+    install -d $out/share/policyserv
+    cp -a migrations $out/share/policyserv/
+  '';
+
+  postFixup = ''
+    # give the "app" a readable name, e.g. for ps, top
+    mv $out/bin/{app,policyserv}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "MSC4284 Policy Server implementation";
+    homepage = "https://github.com/matrix-org/policyserv";
+    changelog = "https://github.com/matrix-org/policyserv/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "policyserv";
+  };
+})
