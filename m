From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: enable transparent proxy
Date: Mon, 25 Aug 2025 08:24:21 +0000
Message-ID: <436718.patch.0d2cb8ae9e4c@nixpkgs.nixlore.dev>
In-Reply-To: <436718@nixpkgs.nixlore.dev>
References: <436718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436718/commits/0d2cb8ae9e4ca7d15a89d08975e352ff59788bb1
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haproxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index 40e2ecd9bd45..beb0d4cece97 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     "SSL_INC=${lib.getDev sslPkg}/include"
     "SSL_LIB=${lib.getDev sslPkg}/lib"
     "USE_QUIC=yes"
+    "USE_TPROXY=1"
   ]
   ++ lib.optionals (sslLibrary == "aws-lc") [
     "USE_OPENSSL_AWSLC=true"
@@ -103,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "USE_GETADDRINFO=1"
+    "USE_LINUX_TPROXY=1"
   ]
   ++ lib.optionals withPrometheusExporter [
     "USE_PROMEX=yes"
