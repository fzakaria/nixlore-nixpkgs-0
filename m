From: "wolfram444" <kamiltox2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarmoqchi: init at 2.0.0
Date: Sat, 18 Apr 2026 13:25:53 +0000
Message-ID: <511152.patch.5755b87b1254@nixpkgs.nixlore.dev>
In-Reply-To: <511152@nixpkgs.nixlore.dev>
References: <511152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511152/commits/5755b87b1254f76486268ddb6c2084cbeee4c90f
X-GitHub-Login: wolfram444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarmoqchi/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ta/tarmoqchi/package.nix

diff --git a/pkgs/by-name/ta/tarmoqchi/package.nix b/pkgs/by-name/ta/tarmoqchi/package.nix
new file mode 100644
index 000000000000..87b1cae9621c
--- /dev/null
+++ b/pkgs/by-name/ta/tarmoqchi/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  fetchurl,
+  ...
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tarmoqchi";
+  version = "2.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/floss-uz-community/tarmoqchi/archive/refs/tags/Tarmoqchi-${finalAttrs.version}.tar.gz";
+    hash = "sha256-II8MME5Lsp5aO3szwm/jF9M/ON95ZVLnt81KAS4p6nE=";
+
+  };
+  __structuredAttrs = true;
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/tarmoqchi
+  '';
+  vendorHash = "sha256-0Qxw+MUYVgzgWB8vi3HBYtVXSq/btfh4ZfV/m1chNrA=";
+  modRoot = "cli";
+
+  meta = {
+    description = "HTTP & TCP tunnelling";
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "tarmoqchi";
+    homepage = "https://tarmoqchi.uz";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      orzklv
+      wolfram444
+    ];
+  };
+
+})
