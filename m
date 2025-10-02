From: "AsciiMoth" <ascii@moth.contact>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] version: init at 0.1.0
Date: Thu, 02 Oct 2025 12:02:01 +0000
Message-ID: <447980.patch.7fd5889377e9@nixpkgs.nixlore.dev>
In-Reply-To: <447980@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980/commits/7fd5889377e97e1f0a45926334db2a35effba3da
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/version/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ve/version/package.nix

diff --git a/pkgs/by-name/ve/version/package.nix b/pkgs/by-name/ve/version/package.nix
new file mode 100644
index 000000000000..dc45f7284051
--- /dev/null
+++ b/pkgs/by-name/ve/version/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "version";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "asciimoth";
+    repo = "version";
+    rev = "v${version}";
+    hash = "sha256-TOmShw4nRyTWv2F0/p9X5WHjLSUz/dYCkp6/+NrILGo=";
+  };
+
+  vendorHash = "sha256-TGrtVY1ut76K2J/dpt3OvuXaOkAAnxFTYVl1aTii+AI=";
+
+  postInstall = ''
+    mkdir -p $out/share/man/man1
+    install -Dm644 man/version.1 $out/share/man/man1/version.1
+  '';
+
+  meta = {
+    description = "Multi-source semantic version management tool ";
+    homepage = "https://github.com/asciimoth/version";
+    maintainers = with lib.maintainers; [ asciimoth ];
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "version";
+  };
+}
