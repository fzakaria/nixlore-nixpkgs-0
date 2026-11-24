From: "Woojong Koh" <1053445+wjkoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tgread: init at 0.1.0
Date: Tue, 24 Nov 2026 00:18:22 +0000
Message-ID: <592342.patch.55bb04373e92@nixpkgs.nixlore.dev>
In-Reply-To: <592342@nixpkgs.nixlore.dev>
References: <592342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592342/commits/55bb04373e926103b8eca6b0348a0ce6a3eaa406
X-GitHub-Login: wjkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/tg/tgread/package.nix | 45 ++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/tg/tgread/package.nix

diff --git a/pkgs/by-name/tg/tgread/package.nix b/pkgs/by-name/tg/tgread/package.nix
new file mode 100644
index 000000000000..7ea5887ae8de
--- /dev/null
+++ b/pkgs/by-name/tg/tgread/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tgread";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "wjkoh";
+    repo = "tgread";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gYGZkl/QJWj00mRuaQ8XC1J7kNKiZd9Lp5eBIH1bomE=";
+  };
+
+  vendorHash = "sha256-BvuHOD8/T1lnyzTPk4k5sACux8tQZ33NAkZnBOA/zwI=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.appVersion=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimal, compile-time read-only Telegram MTProto MCP server and CLI";
+    homepage = "https://github.com/wjkoh/tgread";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wjkoh ];
+    mainProgram = "tgread";
+  };
+})
