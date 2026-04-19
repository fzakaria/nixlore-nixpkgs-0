From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wappalyzergo: init at 0.2.77
Date: Sun, 19 Apr 2026 21:23:16 +0000
Message-ID: <511566.patch.46eeea691b3a@nixpkgs.nixlore.dev>
In-Reply-To: <511566@nixpkgs.nixlore.dev>
References: <511566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511566/commits/46eeea691b3a3f6ab238d38855a5819baa4fe938
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation of the Wappalyzer Technology Detection Library

https://github.com/projectdiscovery/wappalyzergo
---
 pkgs/by-name/wa/wappalyzergo/package.nix | 34 ++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/wa/wappalyzergo/package.nix

diff --git a/pkgs/by-name/wa/wappalyzergo/package.nix b/pkgs/by-name/wa/wappalyzergo/package.nix
new file mode 100644
index 000000000000..3d7bbf2da7ff
--- /dev/null
+++ b/pkgs/by-name/wa/wappalyzergo/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "wappalyzergo";
+  version = "0.2.77";
+
+  src = fetchFromGitHub {
+    owner = "projectdiscovery";
+    repo = "wappalyzergo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lU9AhjbM2Ph54aVNyJB+c7CnbovkSIQmGsUa+2SHd14=";
+  };
+
+  vendorHash = "sha256-HTh1iNGQXmYe9eNEBhZixr8jyBqWsKhTcUHX4vzItIU=";
+
+  ldflags = [ "-s" ];
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  meta = {
+    description = "Implementation of the Wappalyzer Technology Detection Library";
+    homepage = "https://github.com/projectdiscovery/wappalyzergo";
+    changelog = "https://github.com/projectdiscovery/wappalyzergo/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "wappalyzergo";
+  };
+})
