From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snip: init at 0.8.1
Date: Sun, 29 Mar 2026 13:21:25 +0000
Message-ID: <504687.patch.3d6f26124737@nixpkgs.nixlore.dev>
In-Reply-To: <504687@nixpkgs.nixlore.dev>
References: <504687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504687/commits/3d6f2612473774360fc69ae30ffd3a062f577412
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snip/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/sn/snip/package.nix

diff --git a/pkgs/by-name/sn/snip/package.nix b/pkgs/by-name/sn/snip/package.nix
new file mode 100644
index 000000000000..26aa8bf0636f
--- /dev/null
+++ b/pkgs/by-name/sn/snip/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "snip";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "edouard-claude";
+    repo = "snip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-95CHMKE894IkQONvVKO44/9bEfXzJrNRV+iVIVRx8TA=";
+  };
+
+  vendorHash = "sha256-2MxFZqjNuLzcuu+bsLyOyHIakCxh7j0FUx8LsjZRhrY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "CLI proxy that reduces LLM token consumption by filtering verbose shell output";
+    homepage = "https://github.com/edouard-claude/snip";
+    changelog = "https://github.com/edouard-claude/snip/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gdifolco ];
+    mainProgram = "snip";
+  };
+})
