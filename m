From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldfinder: init at 0.0.2
Date: Sat, 04 Jul 2026 12:28:33 +0000
Message-ID: <538360.patch.060e9bd242e9@nixpkgs.nixlore.dev>
In-Reply-To: <538360@nixpkgs.nixlore.dev>
References: <538360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538360/commits/060e9bd242e9987ba3d7991d91e146170367909e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for discovering private TLDs

https://github.com/projectdiscovery/tldfinder
---
 pkgs/by-name/tl/tldfinder/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/tl/tldfinder/package.nix

diff --git a/pkgs/by-name/tl/tldfinder/package.nix b/pkgs/by-name/tl/tldfinder/package.nix
new file mode 100644
index 000000000000..232aacb52b59
--- /dev/null
+++ b/pkgs/by-name/tl/tldfinder/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tldfinder";
+  version = "0.0.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "projectdiscovery";
+    repo = "tldfinder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GUhhZK9jNGRQKDL6PIUmbVwhcFIUSI92YRnx0UcL680=";
+  };
+
+  vendorHash = "sha256-lY9AouIIj2OFBRLeaE/8KdF2siiBTuD8ieWdPZVNI9I=";
+
+  ldflags = [ "-s" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for discovering private TLDs";
+    homepage = "https://github.com/projectdiscovery/tldfinder";
+    changelog = "https://github.com/projectdiscovery/tldfinder/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "tldfinder";
+  };
+})
