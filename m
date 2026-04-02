From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] utf8cpp: enable tests
Date: Thu, 02 Apr 2026 19:11:43 +0000
Message-ID: <506096.patch.fb4289a59a6e@nixpkgs.nixlore.dev>
In-Reply-To: <506096@nixpkgs.nixlore.dev>
References: <506096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506096/commits/fb4289a59a6e15417cb98c33c0723828927fdc87
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As were present in the utfcpp expression.
---
 pkgs/by-name/ut/utf8cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index dc264256f166..a21fecf00858 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "UTF8CPP_ENABLE_TESTS" true)
+  ];
+  doCheck = true;
+
   meta = {
     homepage = "https://github.com/nemtrif/utfcpp";
     changelog = "https://github.com/nemtrif/utfcpp/releases/tag/v${finalAttrs.version}";
