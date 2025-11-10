From: "quasigod" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] secrethound: init at 1.0.0
Date: Mon, 10 Nov 2025 19:39:04 +0000
Message-ID: <460447.patch.fea9c0def138@nixpkgs.nixlore.dev>
In-Reply-To: <460447@nixpkgs.nixlore.dev>
References: <460447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460447/commits/fea9c0def13859f0c170fdec64a586afc83f42c5
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secrethound/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/se/secrethound/package.nix

diff --git a/pkgs/by-name/se/secrethound/package.nix b/pkgs/by-name/se/secrethound/package.nix
new file mode 100644
index 000000000000..191a21aae457
--- /dev/null
+++ b/pkgs/by-name/se/secrethound/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "secrethound";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "rafabd1";
+    repo = "SecretHound";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nXL7ly4W4MIXy3DcWeTPfP3t77M72EDxaqjQWwNu/TY=";
+  };
+
+  vendorHash = "sha256-oTyI3/+evDTzyH+BjfSP0A1r2bYVAMxtWRsg0G1d2zQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "A powerful CLI tool designed to find secrets in JavaScript files, web pages, and other text sources.";
+    homepage = "https://github.com/rafabd1/SecretHound";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.michaelBelsanti ];
+    mainProgram = "secrethound";
+  };
+})
