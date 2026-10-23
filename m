From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracecompass: generate the bundled JustJ JRE's cacerts from cacert
Date: Fri, 23 Oct 2026 14:11:27 +0000
Message-ID: <577599.c6366883420@nixpkgs.nixlore.dev>
In-Reply-To: <577599@nixpkgs.nixlore.dev>
References: <577599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577599#issuecomment-6366883420
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI just rewrote the change with `cd` instead of `pushd popd`, seems like most maintainers preferred that formulation

```diff
diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
index 309d102fb..fdb6b183e 100644
--- a/pkgs/by-name/tr/tracecompass/package.nix
+++ b/pkgs/by-name/tr/tracecompass/package.nix
@@ -80,13 +80,14 @@ stdenv.mkDerivation (finalAttrs: rec {

     patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/trace-compass/tracecompass

     # regenerate the bundled JustJ JRE's CA keystore from cacert, as openjdk does
-    pushd $out/trace-compass/plugins/org.eclipse.justj.openjdk.*/jre/lib/security
-    rm cacerts
-    JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
-      ${jre-generate-cacerts} ${jdk21}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
-    popd
+    (
+      cd $out/trace-compass/plugins/org.eclipse.justj.openjdk.*/jre/lib/security
+      rm cacerts
+      JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+        ${jre-generate-cacerts} ${jdk21}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+    )

     mkdir -p $out/bin
     makeWrapper $out/trace-compass/tracecompass $out/bin/tracecompass \
       --prefix PATH : ${lib.makeBinPath [ jdk21 ]} \
```
