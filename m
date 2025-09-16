From: "mzntori" <mzntori@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nrc-wrapper-go: init at v1.3.8-2
Date: Tue, 16 Sep 2025 17:53:07 +0000
Message-ID: <443525.patch.7840794c5e0d@nixpkgs.nixlore.dev>
In-Reply-To: <443525@nixpkgs.nixlore.dev>
References: <443525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443525/commits/7840794c5e0d82f82a925faac4ef053f43f06ff7
X-GitHub-Login: mzntori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrc-wrapper-go/package.nix | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/nr/nrc-wrapper-go/package.nix

diff --git a/pkgs/by-name/nr/nrc-wrapper-go/package.nix b/pkgs/by-name/nr/nrc-wrapper-go/package.nix
new file mode 100644
index 000000000000..08654db3f3c9
--- /dev/null
+++ b/pkgs/by-name/nr/nrc-wrapper-go/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildGoModule,
+}:
+buildGoModule (finalAttrs: {
+  pname = "nrc-wrapper-go";
+  version = "1.3.8-2";
+
+  src = fetchFromGitHub {
+    owner = "technicfan";
+    repo = "nrc-wrapper-go";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LNLnh3Vnr4OKIXbTg5HgOKopkchKP8XS/eTw2tBe20I=";
+  };
+
+  vendorHash = "sha256-PvwvVavGTV5QGprMn1M2SOq6upaYCzyzM6dNvZzlXo4=";
+
+  postInstall = ''
+    mv $out/bin/main $out/bin/nrc-wrapper
+  '';
+
+  meta = {
+    description = "NoRisk-Client wrapper for 3rd-Party Minecraft launchers written in go";
+    homepage = "https://github.com/technicfan/nrc-wrapper-go/tree/main";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    mainProgram = "nrc-wrapper";
+    maintainers = with lib.maintainers; [ mzntori ];
+  };
+})
