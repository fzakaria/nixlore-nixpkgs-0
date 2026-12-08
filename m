From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.yamaa: fix build
Date: Tue, 08 Dec 2026 10:40:26 +0000
Message-ID: <599175.patch.ef641c0e4e5a@nixpkgs.nixlore.dev>
In-Reply-To: <599175@nixpkgs.nixlore.dev>
References: <599175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599175/commits/ef641c0e4e5a16526db83756ee8c8b3b65154272
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..6ff1ff15cc29 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1136,6 +1136,10 @@ let
     xml2 = [ pkgs.pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.perl ];
     xmlrectr = [ pkgs.pkg-config ];
     xslt = [ pkgs.pkg-config ];
+    yamaa = with pkgs; [
+      cargo
+      rustc
+    ];
     yaml12 = with pkgs; [
       cargo
       rustc
