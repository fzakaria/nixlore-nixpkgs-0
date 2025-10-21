From: "adam" <me@adamperkowski.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-webhook: init at 0.2.0
Date: Tue, 21 Oct 2025 00:42:13 +0000
Message-ID: <454040.patch.bcfb9e6fadfb@nixpkgs.nixlore.dev>
In-Reply-To: <454040@nixpkgs.nixlore.dev>
References: <454040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454040/commits/bcfb9e6fadfb88044722e5b5aad89fec6673d77e
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-webhook/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-webhook/package.nix

diff --git a/pkgs/by-name/gh/gh-webhook/package.nix b/pkgs/by-name/gh/gh-webhook/package.nix
new file mode 100644
index 000000000000..86655fa75d45
--- /dev/null
+++ b/pkgs/by-name/gh/gh-webhook/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gh-webhook";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "cli";
+    repo = "gh-webhook";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y/lJmLxuTIZoxkxSksLxZ7nOBfOOSMD8Z08Ku9f0na8=";
+  };
+
+  vendorHash = "sha256-MAvrtuxB0iH+1ESYrE1JZFUE1Jy8TaAAnhTuwsh+frc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "GitHub CLI extension to chatter with Webhooks";
+    homepage = "https://github.com/cli/gh-webhook";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ adamperkowski ];
+    mainProgram = "gh-webhook";
+  };
+})
