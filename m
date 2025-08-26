From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptcpdump: init at 0.37.0
Date: Tue, 26 Aug 2025 04:18:42 +0000
Message-ID: <437003.patch.bea5958c63ff@nixpkgs.nixlore.dev>
In-Reply-To: <437003@nixpkgs.nixlore.dev>
References: <437003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437003/commits/bea5958c63ff1df0d34c7a804691299f7fcb181e
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptcpdump/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pt/ptcpdump/package.nix

diff --git a/pkgs/by-name/pt/ptcpdump/package.nix b/pkgs/by-name/pt/ptcpdump/package.nix
new file mode 100644
index 000000000000..d392993454f4
--- /dev/null
+++ b/pkgs/by-name/pt/ptcpdump/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  versionCheckHook,
+  buildGoModule,
+  libpcap,
+}:
+
+buildGoModule (finalAttr: {
+  pname = "ptcpdump";
+  version = "0.37.0";
+
+  src = fetchFromGitHub {
+    owner = "mozillazg";
+    repo = "ptcpdump";
+    tag = "v${finalAttr.version}";
+    hash = "sha256-ouH7VFWSCOElbmbSWAkmM4dtNVp545mC/FnoNAFtaEw=";
+  };
+
+  vendorHash = null;
+
+  buildInputs = [ libpcap ];
+
+  tags = [ "dynamic" ];
+
+  ldflags = [
+    "-X github.com/mozillazg/ptcpdump/internal.Version=v${finalAttr.version}"
+  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  checkFlags =
+    let
+      # Skip tests that require network access
+      skippedTests = [
+        "Test_loadSpecFromBTFHub"
+        "Test_loadSpecFromOpenanolis"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    homepage = "https://github.com/mozillazg/ptcpdump/";
+    description = "Process-aware, eBPF-based tcpdump";
+    mainProgram = "ptcpdump";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ neilmayhew ];
+    platforms = lib.platforms.linux;
+  };
+})
