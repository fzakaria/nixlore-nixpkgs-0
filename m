From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aperture-cli: init at 0.0.8
Date: Sat, 18 Jul 2026 16:29:19 +0000
Message-ID: <543268.patch.05369419249f@nixpkgs.nixlore.dev>
In-Reply-To: <543268@nixpkgs.nixlore.dev>
References: <543268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543268/commits/05369419249ff0684357a7b8e7007f8af32991ef
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aperture-cli/package.nix | 31 ++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ap/aperture-cli/package.nix

diff --git a/pkgs/by-name/ap/aperture-cli/package.nix b/pkgs/by-name/ap/aperture-cli/package.nix
new file mode 100644
index 000000000000..11ef08ba05ee
--- /dev/null
+++ b/pkgs/by-name/ap/aperture-cli/package.nix
@@ -0,0 +1,31 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "aperture-cli";
+  version = "0.0.8";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tailscale";
+    repo = "aperture-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s+slAWcv6IJtfCJK8wORGsl7X0KoVXnxajYSD/AvbcI=";
+  };
+
+  vendorHash = "sha256-LXkf5l52+7JflU39MY4aNwiLa9rYaB4G1mPTRhm+l/8=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/tailscale/aperture-cli";
+    changelog = "https://github.com/tailscale/aperture-cli/releases/tag/${finalAttrs.src.tag}";
+    description = "An agentic coding launcher for Tailscale Aperture";
+    maintainers = with lib.maintainers; [ pascalj ];
+    license = lib.licenses.bsd3;
+    mainProgram = "aperture";
+  };
+})
