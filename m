From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] android-ota-payload-extractor: init at 1.1
Date: Wed, 10 Dec 2025 14:02:24 +0000
Message-ID: <469601.patch.955a5f2c815e@nixpkgs.nixlore.dev>
In-Reply-To: <469601@nixpkgs.nixlore.dev>
References: <469601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469601/commits/955a5f2c815e8bbad7b41bef86f0c4fee0f4d2c5
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../android-ota-payload-extractor/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/an/android-ota-payload-extractor/package.nix

diff --git a/pkgs/by-name/an/android-ota-payload-extractor/package.nix b/pkgs/by-name/an/android-ota-payload-extractor/package.nix
new file mode 100644
index 000000000000..d1e5d1080381
--- /dev/null
+++ b/pkgs/by-name/an/android-ota-payload-extractor/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finallAttrs: {
+  pname = "android-ota-payload-extractor";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "tobyxdd";
+    repo = "android-ota-payload-extractor";
+    tag = "v${finallAttrs.version}";
+    hash = "sha256-Ln9HSM3mmba5XrzPCmgdn+erGK1v/POz586K/D4krnY=";
+  };
+
+  vendorHash = "sha256-JsinGljnb+kC0QgaF4Vbi6Mh3Lwwwk/SbC+p5WLt08A=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "A fast & natively cross-platform Android OTA payload extractor written in Go";
+    homepage = "https://github.com/tobyxdd/android-ota-payload-extractor";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "android-ota-payload-extractor";
+  };
+})
