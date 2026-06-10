From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hooksmith: init at 1.13.0
Date: Wed, 10 Jun 2026 17:27:10 +0000
Message-ID: <530437.patch.7d26498741f4@nixpkgs.nixlore.dev>
In-Reply-To: <530437@nixpkgs.nixlore.dev>
References: <530437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530437/commits/7d26498741f40df7bcc91a9832a6ffa74f19c938
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooksmith/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ho/hooksmith/package.nix

diff --git a/pkgs/by-name/ho/hooksmith/package.nix b/pkgs/by-name/ho/hooksmith/package.nix
new file mode 100644
index 000000000000..f0bd36009340
--- /dev/null
+++ b/pkgs/by-name/ho/hooksmith/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hooksmith";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "TomPlanche";
+    repo = "hooksmith";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-03EXvJctt/Ro27rna7DrCR1IdxIH2kFEQobSbK84p0s=";
+  };
+
+  cargoHash = "sha256-h0kzRDC5W6L/oLllTneKlGbmXxA0tQjmLNdNUesbpHw=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Trivial git hook management tool";
+    homepage = "https://github.com/TomPlanche/hooksmith";
+    changelog = "https://github.com/TomPlanche/hooksmith/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ ilya-epifanov ];
+    mainProgram = "hooksmith";
+  };
+})
