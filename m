From: =?utf-8?q?Daniel_H=C3=A4hnke?= <11663234+refactoriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stalk: init at 0.7.3
Date: Fri, 13 Mar 2026 13:44:43 +0000
Message-ID: <499562.patch.3c88bcc2f444@nixpkgs.nixlore.dev>
In-Reply-To: <499562@nixpkgs.nixlore.dev>
References: <499562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499562/commits/3c88bcc2f444ddd00478c5725ee8ae5542c2b7fd
X-GitHub-Login: refactoriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalk/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/st/stalk/package.nix

diff --git a/pkgs/by-name/st/stalk/package.nix b/pkgs/by-name/st/stalk/package.nix
new file mode 100644
index 000000000000..cf0fb92ea086
--- /dev/null
+++ b/pkgs/by-name/st/stalk/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromCodeberg,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "stalk";
+  version = "0.7.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "xrstf";
+    repo = "stalk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DeDmfoNYoF1JRHg4LkQrjbntOhgjdOrBFTxp2JAgSnA=";
+  };
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-cWpj9MgqwsoTNTu/Wf5Nq/tDQUUhbNyCBxjZGZH+hoI=";
+
+  meta = {
+    description = "Watch your Kubernetes Resources change";
+    longDescription = ''
+      A command line tool to watch a given set of kubernetes resources and print the diffs for every change.
+    '';
+    homepage = "https://codeberg.org/xrstf/stalk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ refactoriel ];
+    mainProgram = "stalk";
+  };
+})
