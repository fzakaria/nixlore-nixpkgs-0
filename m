From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] electron: allow use of suid sandbox if available at runtime
Date: Mon, 07 Sep 2026 16:41:43 +0000
Message-ID: <560945.patch.f2c89dbe2427@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945/commits/f2c89dbe24272a14428d79180908c784728e370c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follows https://github.com/NixOS/nixpkgs/blob/ee9f3748e4a58da598d4cbdf599677bedeb83856/pkgs/applications/networking/browsers/chromium/default.nix#L147-L152

On non-NixOS linux:

```
bash-5.3$ nix build .#element-desktop
bash-5.3$ ./result/bin/element-desktop
[1018503:0907/183808.106421:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/ybjj4sa6isrx56mx0scjrghhb5n59v55-electron-42.9.3/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
Trace/breakpoint trap      (core dumped) ./result/bin/element-desktop
bash-5.3$ nix eval .#element-desktop.sandboxExecutableName
"__electron_42-suid-sandbox"
bash-5.3$ sudo cp /nix/store/ybjj4sa6isrx56mx0scjrghhb5n59v55-electron-42.9.3/libexec/electron/chrome-sandbox /run/wrappers/bin/__electron_42-suid-sandbox
bash-5.3$ sudo chmod 0000 /run/wrappers/bin/__electron_42-suid-sandbox
bash-5.3$ sudo chmod u+s,g-s,u+rx,g+x,o+x /run/wrappers/bin/__electron_42-suid-sandbox
bash-5.3$ ./result/bin/element-desktop
```

And now it works, so I can add this as `security.wrappers.${element-desktop.sandboxExecutableName}` in system-manager.
---
 pkgs/development/tools/electron/wrapper.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/wrapper.nix b/pkgs/development/tools/electron/wrapper.nix
index 5f4b61abc575..73a5380c19eb 100644
--- a/pkgs/development/tools/electron/wrapper.nix
+++ b/pkgs/development/tools/electron/wrapper.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   electron-unwrapped,
   wrapGAppsHook3,
@@ -7,6 +8,8 @@
   glib,
   gtk3,
   gtk4,
+
+  sandboxExecutableName ? "__electron_${lib.versions.major electron-unwrapped.version}-suid-sandbox",
 }:
 
 stdenv.mkDerivation {
@@ -31,7 +34,10 @@ stdenv.mkDerivation {
     mkdir -p $out/bin
     makeWrapper "${electron-unwrapped}/libexec/electron/electron" "$out/bin/electron" \
       "''${gappsWrapperArgs[@]}" \
-      --set CHROME_DEVEL_SANDBOX $out/libexec/electron/chrome-sandbox
+      --run 'export CHROME_DEVEL_SANDBOX="$(
+              [ -x /run/wrappers/bin/${sandboxExecutableName} ] \
+              && echo /run/wrappers/bin/${sandboxExecutableName} \
+              || echo '$out'/libexec/electron/chrome-sandbox)"'
 
     ln -s ${electron-unwrapped}/libexec $out/libexec
   '';
@@ -39,6 +45,7 @@ stdenv.mkDerivation {
   passthru = {
     unwrapped = electron-unwrapped;
     inherit (electron-unwrapped) headers dist;
+    inherit sandboxExecutableName;
   };
 
   __structuredAttrs = true;
