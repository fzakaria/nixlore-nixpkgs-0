From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scilab-bin: generate cacerts from cacert
Date: Fri, 23 Oct 2026 11:24:14 +0000
Message-ID: <577770.patch.89afd381a888@nixpkgs.nixlore.dev>
In-Reply-To: <577770@nixpkgs.nixlore.dev>
References: <577770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577770/commits/89afd381a888d7497fdedc57bbd0815d9b837514
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scilab-bin/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index 1dd71cc5678b..eb7970235498 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -40,6 +40,9 @@
   libxcomposite,
   libxdamage,
 
+  cacert,
+  jre-generate-cacerts,
+
   coreutils,
   gnugrep,
   gnused,
@@ -192,7 +195,20 @@ let
       (lib.makeLibraryPath finalAttrs.buildInputs)
     ];
 
+    # keytool must already be patched when postFixup regenerates cacerts
+    dontAutoPatchelf = true;
+
     postFixup = ''
+      autoPatchelf -- "$out"
+
+      # regenerate the bundled JRE's CA keystore from cacert, as openjdk does
+      pushd $out/thirdparty/java/lib/security
+      rm cacerts
+      JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+        ${jre-generate-cacerts} $out/thirdparty/java/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+      [ -s cacerts ] || { echo "failed to generate cacerts" >&2; exit 1; }
+      popd
+
       for f in scilab scilab-cli scilab-adv-cli scinotes xcos; do
         wrapProgram $out/bin/$f \
           "''${gappsWrapperArgs[@]}" \
