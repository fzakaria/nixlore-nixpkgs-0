From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ly: populate $out/etc directory with relevant files
Date: Tue, 21 Apr 2026 10:14:38 +0000
Message-ID: <512045.patch.193b32f5b828@nixpkgs.nixlore.dev>
In-Reply-To: <512045@nixpkgs.nixlore.dev>
References: <512045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512045/commits/193b32f5b82877a3e0b8dbd1c0dd86bf8d5681ef
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/ly/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index daf66812a337..799013c2c26d 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -48,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Denable_x11_support=${lib.boolToString x11Support}"
   ];
 
+  postInstall = ''
+    install -Dm0644 res/config.ini "$out/etc/config.ini"
+    install -Dm0755 res/setup.sh "$out/etc/setup.sh"
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
