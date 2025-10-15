From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lite-xl: fix SDL3 dependency linking
Date: Wed, 15 Oct 2025 15:23:21 +0000
Message-ID: <452287.patch.eba774055734@nixpkgs.nixlore.dev>
In-Reply-To: <452287@nixpkgs.nixlore.dev>
References: <452287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452287/commits/eba774055734498ec627c4e9343409bd3ebe0676
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lite-xl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/lite-xl/package.nix b/pkgs/by-name/li/lite-xl/package.nix
index c690b84dff08..50b639093b53 100644
--- a/pkgs/by-name/li/lite-xl/package.nix
+++ b/pkgs/by-name/li/lite-xl/package.nix
@@ -39,6 +39,12 @@ stdenv.mkDerivation {
     sdl3
   ];
 
+  # Fix SDL3 static linking issue
+  postPatch = ''
+    substituteInPlace src/meson.build \
+      --replace-fail "dependency('sdl3', static: true)" "dependency('sdl3', static: false)"
+  '';
+
   mesonFlags = [
     "-Duse_system_lua=true"
   ];
