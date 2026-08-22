From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libei: make systemd dependency optional
Date: Sat, 22 Aug 2026 00:16:39 +0000
Message-ID: <555252.patch.7ce5e1561228@nixpkgs.nixlore.dev>
In-Reply-To: <555252@nixpkgs.nixlore.dev>
References: <555252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555252/commits/7ce5e156122886b06e4a0af2ead2d79532eba499
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libei/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libei/package.nix b/pkgs/by-name/li/libei/package.nix
index d7c6559976f1..24630a775a9c 100644
--- a/pkgs/by-name/li/libei/package.nix
+++ b/pkgs/by-name/li/libei/package.nix
@@ -11,6 +11,7 @@
   pkg-config,
   protobuf,
   protobufc,
+  systemdSupport ? stdenv.hostPlatform.isLinux,
   systemdLibs,
   buildPackages,
   epoll-shim,
@@ -52,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     protobuf
     protobufc
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ++ lib.optionals systemdSupport [
     systemdLibs
   ]
   ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
