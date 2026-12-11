From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ngrep: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:23:48 +0000
Message-ID: <600699.patch.e1d7ade3c3f2@nixpkgs.nixlore.dev>
In-Reply-To: <600699@nixpkgs.nixlore.dev>
References: <600699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600699/commits/e1d7ade3c3f2d131fa11061ca44207e4910ed3bb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrep/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ng/ngrep/package.nix b/pkgs/by-name/ng/ngrep/package.nix
index 0ea285cab87b..d741a5538743 100644
--- a/pkgs/by-name/ng/ngrep/package.nix
+++ b/pkgs/by-name/ng/ngrep/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qlzxtIsim7ABRwZ4lVQosH+EXkiIK3pb2Ug0OdMZrHs=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
     libpcap
@@ -29,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-pcre2"
     "--disable-pcap-restart"
     "--with-pcap-includes=${libpcap}/include"
+    "NGREP_PCRE2_CONFIG_SCRIPT=${lib.getExe' (lib.getDev pcre2) "pcre2-config"}"
   ];
 
   preConfigure = ''
