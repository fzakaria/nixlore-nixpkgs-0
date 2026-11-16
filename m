From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mail-tlsa-check-exporter: shutdown SMTP session gracefully
Date: Mon, 16 Nov 2026 19:41:59 +0000
Message-ID: <589142.patch.0a1c4fc1b210@nixpkgs.nixlore.dev>
In-Reply-To: <589142@nixpkgs.nixlore.dev>
References: <589142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589142/commits/0a1c4fc1b2108cd4667c3e677d9733935d511832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves connection loss warnings and SSL_accept errors in the Postfix
log.
---
 .../ma/mail-tlsa-check-exporter/package.nix   |  5 ++++
 .../smtp-shutdown.patch                       | 26 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ma/mail-tlsa-check-exporter/smtp-shutdown.patch

diff --git a/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix b/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
index 05aebe64bae1..4fd56bfa26f3 100644
--- a/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
+++ b/pkgs/by-name/ma/mail-tlsa-check-exporter/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5c3epExz3tv6gRiIfpDyV1pkfcRVWjtNpl93LWsYKdk=";
   };
 
+  patches = [
+    # https://github.com/ietf-tools/mail-tlsa-check-exporter/pull/7
+    ./smtp-shutdown.patch
+  ];
+
   nativeBuildInputs = [
     makeWrapper
   ];
diff --git a/pkgs/by-name/ma/mail-tlsa-check-exporter/smtp-shutdown.patch b/pkgs/by-name/ma/mail-tlsa-check-exporter/smtp-shutdown.patch
new file mode 100644
index 000000000000..009d7635d380
--- /dev/null
+++ b/pkgs/by-name/ma/mail-tlsa-check-exporter/smtp-shutdown.patch
@@ -0,0 +1,26 @@
+From 9a227d17e23017d9019a2a129f26c855d9b697bf Mon Sep 17 00:00:00 2001
+From: Martin Weinelt <hexa@darmstadt.ccc.de>
+Date: Mon, 16 Nov 2026 20:23:25 +0100
+Subject: [PATCH] fix: terminate SMTP session gracefully in happy path
+
+Ensures SMTP sessions are properly terminated over TLS, preventing
+Postfix from logging unexpected connection losses and TLS shutdown
+errors.
+---
+ index.mjs | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/index.mjs b/index.mjs
+index 115229c..0898e08 100644
+--- a/index.mjs
++++ b/index.mjs
+@@ -115,7 +115,8 @@ async function validateSMTP (ipFamily = 4, expectedHashes) {
+             console.info('-> TLS connected.')
+             const cert = clientTls.getPeerCertificate(true)
+             clearTimeout(clientTimer)
+-            client.end()
++            clientTls.write('QUIT\n')
++            clientTls.end()
+             performance.mark('smtp_end')
+ 
+             // -> Validate expiration
