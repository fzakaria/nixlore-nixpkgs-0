From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] liblcf: fix darwin test
Date: Sun, 25 Oct 2026 22:11:07 +0000
Message-ID: <578992.patch.19940e97b9c5@nixpkgs.nixlore.dev>
In-Reply-To: <578992@nixpkgs.nixlore.dev>
References: <578992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578992/commits/19940e97b9c5a6ff4142ac4b9863298af096df68
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblcf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/liblcf/package.nix b/pkgs/by-name/li/liblcf/package.nix
index 3b524c109b73..f24fb2b2366f 100644
--- a/pkgs/by-name/li/liblcf/package.nix
+++ b/pkgs/by-name/li/liblcf/package.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     inih
   ];
 
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail "[icu-i18n]" "[icu-i18n icu-uc]"
+  '';
+
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   enableParallelBuilding = true;
   enableParallelChecking = true;
