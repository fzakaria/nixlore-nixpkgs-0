From: "Hugo Renard" <hugo.renard@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunner-webrtc: init at 0.5.8
Date: Wed, 23 Jul 2025 10:18:14 +0000
Message-ID: <427706.patch.f5650227261c@nixpkgs.nixlore.dev>
In-Reply-To: <427706@nixpkgs.nixlore.dev>
References: <427706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427706/commits/f5650227261c6aea3b1b23ca05001c57bd6d226a
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stunner-webrtc/package.nix | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/st/stunner-webrtc/package.nix

diff --git a/pkgs/by-name/st/stunner-webrtc/package.nix b/pkgs/by-name/st/stunner-webrtc/package.nix
new file mode 100644
index 000000000000..8dc6ad9718a4
--- /dev/null
+++ b/pkgs/by-name/st/stunner-webrtc/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "stunner";
+  version = "0.5.8";
+
+  src = fetchFromGitHub {
+    owner = "firefart";
+    repo = "stunner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A/k43ZOk/JIpCHBI1ygFBjmbDWWmLMIzuDbM6+8FKdw=";
+  };
+
+  vendorHash = "sha256-cXvHNn4BbVVUVgy5IwCe/K1ISV8CyDilJrNYEK2QFU8=";
+
+  meta = {
+    description = "Test and exploit STUN, TURN and TURN over TCP servers";
+    homepage = "https://github.com/firefart/stunner";
+    changelog = "https://github.com/firefart/stunner/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.cc-by-nc-sa-40;
+    maintainers = with lib.maintainers; [ hougo ];
+    mainProgram = "stunner";
+  };
+})
