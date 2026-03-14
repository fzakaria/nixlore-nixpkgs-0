From: "Clara Rostock" <clara@complexvector.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] age-plugin-fido2prf: init at 0.3.0
Date: Sat, 14 Mar 2026 20:21:27 +0000
Message-ID: <499912.patch.69b073d60f09@nixpkgs.nixlore.dev>
In-Reply-To: <499912@nixpkgs.nixlore.dev>
References: <499912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499912/commits/69b073d60f09e699e834eed1e3d96d77f62288a9
X-GitHub-Login: claraphyll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ag/age-plugin-fido2prf/package.nix        | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ag/age-plugin-fido2prf/package.nix

diff --git a/pkgs/by-name/ag/age-plugin-fido2prf/package.nix b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
new file mode 100644
index 000000000000..8802039bfb8f
--- /dev/null
+++ b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libfido2,
+}:
+buildGoModule (finalAttrs: {
+  pname = "age-plugin-fido2prf";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "FiloSottile";
+    repo = "typage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JGEn1xIzfLyoCWd/aRRG08Z/OoviEyZF+tGEfcj9DXw=";
+  };
+
+  srcRoot = "${finalAttrs.src}/fido2prf/cmd/age-plugin-fido2prf";
+  vendorHash = "sha256-XrgZBvNyVUhKJ87vfd9aZh6aW+JifJWUu/ggNQZKwo0=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  buildInputs = [ libfido2 ];
+
+  meta = {
+    description = "Age plugin to encrypt files with FIDO2 tokens in a way compatible to typage";
+    homepage = "https://github.com/FiloSottile/typage/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ claraphyll ];
+    mainProgram = "age-plugin-fido2prf";
+  };
+})
