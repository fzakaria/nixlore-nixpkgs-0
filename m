From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.pandoc: build failure on sandboxed `aarch64-darwin`
Date: Mon, 30 Nov 2026 07:46:15 +0000
Message-ID: <595355.c7272103160@nixpkgs.nixlore.dev>
In-Reply-To: <595355@nixpkgs.nixlore.dev>
References: <595355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595355#issuecomment-7272103160
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching Pandoc's tests to set `SSL_CERT_FILE` also works:
```patch
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d66f66171d91..5a56e67923b6 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -418,9 +418,21 @@ builtins.intersectAttrs super {
     # <https://pandoc.org/pandoc-server.html#description>.
     # It's simpler to just enable this globally rather than building multiple pandocs.
     (enableCabalFlag "embed_data_files")
-    # pandoc still references these data files and we can't prevent their installation.
-    # pkgs.pandoc removes the reference to $out, so having everything in one place is best.
-    (overrideCabal { enableSeparateDataOutput = false; })
+    (overrideCabal (drv: {
+      # pandoc still references these data files and we can't prevent their installation.
+      # pkgs.pandoc removes the reference to $out, so having everything in one place is best.
+      enableSeparateDataOutput = false;
+
+      # Pandoc's command tests run in a child process with limited environment
+      # variables. Add SSL_CERT_FILE to avoid falling back to /usr/bin/security
+      # on Darwin, which is not allowed by the sandbox:
+      # https://github.com/NixOS/nixpkgs/issues/595355
+      patches = drv.patches or [ ] ++ [
+        (pkgs.replaceVars ./patches/pandoc-tests-set-ssl-cert-file.patch {
+          caBundle = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+        })
+      ];
+    }))
   ];
 
   # So pandoc-server can be used:
diff --git a/pkgs/development/haskell-modules/patches/pandoc-tests-set-ssl-cert-file.patch b/pkgs/development/haskell-modules/patches/pandoc-tests-set-ssl-cert-file.patch
new file mode 100644
index 000000000000..996507f81e2c
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/pandoc-tests-set-ssl-cert-file.patch
@@ -0,0 +1,12 @@
+diff --git a/test/Tests/Helpers.hs b/test/Tests/Helpers.hs
+index 081611ed9..e89a00d92 100644
+--- a/test/Tests/Helpers.hs
++++ b/test/Tests/Helpers.hs
+@@ -101,6 +101,7 @@ setupEnvironment testExePath = do
+            ("TMP",".") :
+            ("LANG","en_US.UTF-8") :
+            ("HOME", "./") :
++           ("SSL_CERT_FILE", "@caBundle@") :
+            maybe [] ((:[]) . ("pandoc_datadir",)) mpdd ++
+            maybe [] ((:[]) . ("LD_LIBRARY_PATH",)) mldpath ++
+            maybe [] ((:[]) . ("DYLD_LIBRARY_PATH",)) mdyldpath
```
