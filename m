From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <git@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libetpan: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Fri, 24 Apr 2026 04:40:19 +0000
Message-ID: <512991.patch.596789c0e813@nixpkgs.nixlore.dev>
In-Reply-To: <512991@nixpkgs.nixlore.dev>
References: <512991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512991/commits/596789c0e813531142f7dadf4d7efc32a9a7b318
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libetpan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libetpan/package.nix b/pkgs/by-name/li/libetpan/package.nix
index c9f3a1566389..bc1f6c6e9bd9 100644
--- a/pkgs/by-name/li/libetpan/package.nix
+++ b/pkgs/by-name/li/libetpan/package.nix
@@ -104,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ openssl ];
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   configureScript = "./autogen.sh";
 
   meta = {
