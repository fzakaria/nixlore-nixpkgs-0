From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signls: init at 0.7.1
Date: Tue, 23 Dec 2025 20:37:01 +0000
Message-ID: <473665.patch.064cac389574@nixpkgs.nixlore.dev>
In-Reply-To: <473665@nixpkgs.nixlore.dev>
References: <473665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473665/commits/064cac389574b873e238233204b1bab98c641016
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/si/signls/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/si/signls/package.nix

diff --git a/pkgs/by-name/si/signls/package.nix b/pkgs/by-name/si/signls/package.nix
new file mode 100644
index 000000000000..043d6aca1cbc
--- /dev/null
+++ b/pkgs/by-name/si/signls/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  alsa-lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "signls";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "emprcl";
+    repo = "signls";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fITsfMgMdv6zW4KEmteCYQdm2NfI2RLbrW44KOwtLOg=";
+  };
+
+  buildInputs = [
+    alsa-lib
+  ];
+
+  vendorHash = "sha256-reNMOb8QRJ+nMa7S2aM/f8wur0yeMDks2b6Skh6uTQQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.AppVersion=v${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Non-linear, generative midi sequencer in the terminal";
+    homepage = "https://github.com/emprcl/signls";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "signls";
+  };
+})
