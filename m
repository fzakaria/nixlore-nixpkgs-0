From: "mads256h" <mail@madsmogensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps3netsrv-go: init at 0.5.1
Date: Fri, 11 Dec 2026 11:45:27 +0000
Message-ID: <600748.patch.53f29e7c8fa2@nixpkgs.nixlore.dev>
In-Reply-To: <600748@nixpkgs.nixlore.dev>
References: <600748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600748/commits/53f29e7c8fa24d18c778d860292e322884e6045b
X-GitHub-Login: mads256h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3netsrv-go/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ps/ps3netsrv-go/package.nix

diff --git a/pkgs/by-name/ps/ps3netsrv-go/package.nix b/pkgs/by-name/ps/ps3netsrv-go/package.nix
new file mode 100644
index 000000000000..8844a231fc30
--- /dev/null
+++ b/pkgs/by-name/ps/ps3netsrv-go/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ps3netsrv-go";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "xakep666";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r5cv8Jdr1oBwo0TsXzTF6+kCVCvmOu2B98xzUiloBVY=";
+  };
+
+  vendorHash = "sha256-L3x6fnwmVoqXRleiC1P2pVAJYdRvWoGbp3PrqRyWHrw=";
+
+  subPackages = [ "cmd/ps3netsrv-go" ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Alternative ps3netsrv implementation for installing games over network";
+    mainProgram = finalAttrs.pname;
+    homepage = "https://github.com/xakep666/${finalAttrs.pname}";
+    changelog = "https://github.com/xakep666/${finalAttrs.pname}/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
