From: "Sleroq" <hireme@sleroq.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beans: init at 0.4.0
Date: Mon, 19 Jan 2026 17:25:24 +0000
Message-ID: <481702.patch.d62cb84da720@nixpkgs.nixlore.dev>
In-Reply-To: <481702@nixpkgs.nixlore.dev>
References: <481702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481702/commits/d62cb84da720938d66743a052c5580b545109ad7
X-GitHub-Login: sleroq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beans/package.nix | 41 +++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/be/beans/package.nix

diff --git a/pkgs/by-name/be/beans/package.nix b/pkgs/by-name/be/beans/package.nix
new file mode 100644
index 000000000000..36e6b0a1741f
--- /dev/null
+++ b/pkgs/by-name/be/beans/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "beans";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "hmans";
+    repo = "beans";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3SgTqR5DGAb5r+VU3YknoWATqglq8G7QV3kTVUSL9u4=";
+  };
+
+  vendorHash = "sha256-TprfPZ/clb7PLMAkxF0y78bCef4XarhgHlIhIPn1nQA=";
+
+  ldflags = [
+    "-s"
+    "-X github.com/hmans/beans/cmd.version=${finalAttrs.version}"
+    "-X github.com/hmans/beans/cmd.commit=${finalAttrs.src.rev}"
+    "-X github.com/hmans/beans/cmd.date=unknown"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Issue tracker for you, your team, and your coding agents";
+    homepage = "https://github.com/hmans/beans";
+    changelog = "https://github.com/hmans/beans/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sleroq ];
+    mainProgram = "beans";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
