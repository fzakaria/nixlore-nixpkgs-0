From: "GustavoWidman (laptop-mac)" <admin@r3dlust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ctrld: init at 1.4.5
Date: Tue, 05 Aug 2025 15:48:28 +0000
Message-ID: <431210.patch.502fc5e329ba@nixpkgs.nixlore.dev>
In-Reply-To: <431210@nixpkgs.nixlore.dev>
References: <431210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431210/commits/502fc5e329ba7fbc3f1348cdc6ffa4779236b020
X-GitHub-Login: GustavoWidman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctrld/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ct/ctrld/package.nix

diff --git a/pkgs/by-name/ct/ctrld/package.nix b/pkgs/by-name/ct/ctrld/package.nix
new file mode 100644
index 000000000000..3bc5ad4b9f3f
--- /dev/null
+++ b/pkgs/by-name/ct/ctrld/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ctrld";
+  version = "1.4.5";
+
+  src = fetchFromGitHub {
+    owner = "Control-D-Inc";
+    repo = "ctrld";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZiNyB8d4x6SBG5MIGqzHzQgFbMCRunPPpGKzffwmXBM=";
+  };
+
+  vendorHash = "sha256-AVR+meUcjpExjUo7J1U6zUPY2B+9NOqBh7K/I8qrqL4=";
+  proxyVendor = true;
+  subPackages = [ "cmd/ctrld" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/Control-D-Inc/ctrld/cmd/cli.version=${finalAttrs.version}"
+    "-X github.com/Control-D-Inc/ctrld/cmd/cli.commit=${finalAttrs.src.rev}"
+  ];
+
+  meta = {
+    description = "Highly configurable, multi-protocol DNS forwarding proxy";
+    homepage = "https://github.com/Control-D-Inc/ctrld";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GustavoWidman ];
+    platforms = lib.platforms.all;
+    mainProgram = "ctrld";
+  };
+})
