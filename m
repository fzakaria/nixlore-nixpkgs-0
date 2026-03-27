From: "Raymond Douglas" <ray@rmdd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] indigo: init at 0.1.10
Date: Fri, 27 Mar 2026 04:02:20 +0000
Message-ID: <503946.patch.3363021930c4@nixpkgs.nixlore.dev>
In-Reply-To: <503946@nixpkgs.nixlore.dev>
References: <503946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503946/commits/3363021930c4834cf59a757fa07eb4400736ea49
X-GitHub-Login: raylas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/indigo/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/in/indigo/package.nix

diff --git a/pkgs/by-name/in/indigo/package.nix b/pkgs/by-name/in/indigo/package.nix
new file mode 100644
index 000000000000..e3ee1fca6569
--- /dev/null
+++ b/pkgs/by-name/in/indigo/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "indigo";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "bluesky-social";
+    repo = "indigo";
+    tag = "tap-v${finalAttrs.version}";
+    hash = "sha256-nDOLIRWTyj/R0h+70+bGi85RVe2OKLNbnSaKyyqc93Q=";
+  };
+
+  vendorHash = "sha256-s1S+b+QbptqJ2mxqkvsn7M5VWfLrlwpWgRjg6lq2WVE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Utilities and source code for Bluesky's atproto services";
+    mainProgram = "tap";
+    homepage = "https://atproto.com";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ raylas ];
+  };
+})
