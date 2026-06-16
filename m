From: "Lyna" <git@blooym.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tap: init at 0.1.10
Date: Tue, 16 Jun 2026 20:11:36 +0000
Message-ID: <532445.patch.cbdc0607fd32@nixpkgs.nixlore.dev>
In-Reply-To: <532445@nixpkgs.nixlore.dev>
References: <532445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532445/commits/cbdc0607fd32e99120288694442defe0e7fd10e4
X-GitHub-Login: Blooym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tap/package.nix | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ta/tap/package.nix

diff --git a/pkgs/by-name/ta/tap/package.nix b/pkgs/by-name/ta/tap/package.nix
new file mode 100644
index 000000000000..f272148d841e
--- /dev/null
+++ b/pkgs/by-name/ta/tap/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "tap";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "bluesky-social";
+    repo = "indigo";
+    rev = "tap-v${finalAttrs.version}";
+    hash = "sha256-nDOLIRWTyj/R0h+70+bGi85RVe2OKLNbnSaKyyqc93Q=";
+  };
+
+  vendorHash = "sha256-s1S+b+QbptqJ2mxqkvsn7M5VWfLrlwpWgRjg6lq2WVE=";
+
+  subPackages = [
+    "cmd/tap"
+  ];
+
+  postPatch = ''
+    substituteInPlace cmd/tap/main.go \
+      --replace-fail "versioninfo.Short()" '"${finalAttrs.version}"' \
+      --replace-fail '"github.com/earthboundkid/versioninfo/v2"' ""
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "ATProtocol firehose sync utility";
+    homepage = "https://github.com/bluesky-social/indigo/tree/main/cmd/tap/README.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      blooym
+    ];
+    mainProgram = "tap";
+  };
+})
