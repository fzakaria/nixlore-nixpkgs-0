From: "Bart Nagel" <bart@tremby.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snapmixer: init at 2.3.3
Date: Sun, 18 Jan 2026 07:59:16 +0000
Message-ID: <481255.patch.1595e6b0c319@nixpkgs.nixlore.dev>
In-Reply-To: <481255@nixpkgs.nixlore.dev>
References: <481255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481255/commits/1595e6b0c31954f80564674d6839f50f73dfdd9a
X-GitHub-Login: tremby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapmixer/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/sn/snapmixer/package.nix

diff --git a/pkgs/by-name/sn/snapmixer/package.nix b/pkgs/by-name/sn/snapmixer/package.nix
new file mode 100644
index 000000000000..b2e9c7754cd8
--- /dev/null
+++ b/pkgs/by-name/sn/snapmixer/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "snapmixer";
+  version = "2.3.3";
+
+  src = fetchFromGitHub {
+    owner = "tremby";
+    repo = "snapmixer";
+    rev = "v${version}";
+    hash = "sha256-xykkYt2WC4mIEynk3wbl+Z7zc2549k/uaTKdeZF9mkQ=";
+  };
+
+  cargoHash = "sha256-5jjp6huS3JN49PhlYiCMsQOh3nAVZ90OmaDpuWkv83U=";
+
+  meta = with lib; {
+    description = "Text-mode volume mixer for Snapcast";
+    homepage = "https://github.com/tremby/snapmixer";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tremby ];
+    mainProgram = "snapmixer";
+  };
+}
