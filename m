From: "tjswysqh-afk" <tjswysqh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rayburst: give the bundled Aria2 Next engine a CA bundle
Date: Sun, 22 Nov 2026 07:32:58 +0000
Message-ID: <591623.patch.147dcaebf357@nixpkgs.nixlore.dev>
In-Reply-To: <591623@nixpkgs.nixlore.dev>
References: <591623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591623/commits/147dcaebf35761c0b10e99b775580e5827b8e4d6
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use rayburst on NixOS and could not download anything with it for about
two weeks. The bundled aria2-next is a prebuilt binary whose OpenSSL only
reads CAs from OPENSSLDIR (/etc/ssl), which NixOS does not populate, so
HTTPS downloads fail with (20) or (19).

This wraps $out/bin/aria2-next with --set-default SSL_CERT_FILE pointing
at cacert. --set-default keeps an explicitly exported SSL_CERT_FILE
winning, and the app spawns the same binary as its sidecar, so the GUI and
direct CLI are both covered.

Assisted-by: omp Grok 4.7
Assisted-by: DeepSeek V4.1 Flash (review)
---
 pkgs/by-name/ra/rayburst/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 717397a74e0a..51b0306d0b39 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -14,6 +14,7 @@
   autoPatchelfHook,
   glib-networking,
   openssl,
+  cacert,
   webkitgtk_4_1,
   libayatana-appindicator,
   sqlite,
@@ -119,6 +120,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --set APPIMAGE "$out/bin/rayburst"
     )
     wrapGApp $out/bin/rayburst
+
+    # The bundled Aria2 Next engine is a prebuilt binary with its own OpenSSL,
+    # which only looks for trust anchors under OPENSSLDIR (/etc/ssl): cert.pem
+    # plus a hashed certs/ directory. NixOS provides neither, so every HTTPS
+    # download aborts with "self-signed certificate in certificate chain (19)"
+    # or "unable to get local issuer certificate (20)". The app spawns this
+    # same binary as its sidecar, so wrapping it covers the GUI and direct CLI
+    # use alike.
+    wrapProgram $out/bin/aria2-next \
+      --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
