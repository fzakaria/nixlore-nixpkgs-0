From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viaduct: init at 0.0.3
Date: Tue, 09 Jun 2026 14:43:21 +0000
Message-ID: <529971.patch.fdb35c3ab811@nixpkgs.nixlore.dev>
In-Reply-To: <529971@nixpkgs.nixlore.dev>
References: <529971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529971/commits/fdb35c3ab811c165b83268b7540f4badcb8fc2b1
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viaduct/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/vi/viaduct/package.nix

diff --git a/pkgs/by-name/vi/viaduct/package.nix b/pkgs/by-name/vi/viaduct/package.nix
new file mode 100644
index 000000000000..a90c7f7373bb
--- /dev/null
+++ b/pkgs/by-name/vi/viaduct/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "viaduct";
+  version = "0.0.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tonhe";
+    repo = "viaduct";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/bj0Khdybgqfyz3qikjk4XbVR7K04Hj7JSfAEHouI7I=";
+  };
+
+  vendorHash = "sha256-nKQbx1YciT3w0Nfq2ZvOTWPRSHMsOpDt2M7X7mSk/lY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.buildVersion=${finalAttrs.src.rev}"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "via --version";
+    };
+  };
+
+  meta = {
+    description = "A modern, terminal-native traceroute tool with real-time ECMP multipath discovery";
+    homepage = "https://github.com/tonhe/viaduct";
+    changelog = "https://github.com/tonhe/viaduct/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frantathefranta ];
+    mainProgram = "via";
+  };
+})
