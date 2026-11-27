From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] growler-k: init at 0-unstable-2026-11-27
Date: Fri, 27 Nov 2026 17:33:27 +0000
Message-ID: <594272.patch.f61de9f7e694@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/f61de9f7e69401c6902ead1025f814ea759af1ec
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

growler/k is a maintained fork of ngn/k.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/gr/growler-k/package.nix | 104 ++++++++++++++++++++++++++
 pkgs/by-name/ng/ngn-k/package.nix     | 101 -------------------------
 pkgs/top-level/aliases.nix            |   1 +
 3 files changed, 105 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/by-name/gr/growler-k/package.nix
 delete mode 100644 pkgs/by-name/ng/ngn-k/package.nix

diff --git a/pkgs/by-name/gr/growler-k/package.nix b/pkgs/by-name/gr/growler-k/package.nix
new file mode 100644
index 000000000000..2fc49fac9b93
--- /dev/null
+++ b/pkgs/by-name/gr/growler-k/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  runtimeShell,
+  ncurses,
+  runCommand,
+  expect,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "growler-k";
+  version = "0-unstable-2026-11-27";
+
+  src = fetchFromCodeberg {
+    owner = "growler";
+    repo = "k";
+    rev = "49827de9482fdcac6f0c3c704617e5fb86d788fd";
+    hash = "sha256-y383okOfa1JykrMeLc9+8BPBdwqDJi4UGerYRt4eIb4=";
+  };
+
+  postPatch = ''
+    # don't use hardcoded /bin/sh
+    for f in repl.k m.c;do
+      substituteInPlace "$f" --replace-fail "/bin/sh" "${runtimeShell}"
+    done
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-include stdint.h"; # no longer provided on glibc. drop when fixed upstream
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  makeFlags = [ "-e" ];
+  buildFlags = [
+    "k"
+    "libk.so"
+  ];
+  checkTarget = "t";
+  doCheck = true;
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  # TODO(@sternenseemann): package bulgarian translation
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 k "$out/bin/k"
+    install -Dm755 repl.k "$out/bin/k-repl"
+    install -Dm755 libk.so "$lib/lib/libk.so"
+    install -Dm644 k.h "$dev/include/k.h"
+    install -Dm644 LICENSE -t "$out/share/growler-k"
+    substituteInPlace "$out/bin/k-repl" \
+      --replace-fail "#!k" "#!$out/bin/k" \
+      --replace-fail '"LICENSE"' '"../share/growler-k/LICENSE"' \
+      --replace-fail '"repl.k"~basename' '"k-repl"~basename' \
+      --replace-fail '"/usr/bin/env";"tput"' '"${lib.getExe' ncurses "tput"}"'
+    runHook postInstall
+  '';
+
+  passthru.tests.repl =
+    runCommand "growler-k-repl-test"
+      {
+        nativeBuildInputs = [ expect ];
+        meta.timeout = 60;
+      }
+      ''
+        expect <<'EOF'
+        set timeout 60
+        spawn ${lib.getExe' finalAttrs.finalPackage "k-repl"}
+        expect_before timeout { exit 1 } eof { exit 1 }
+        expect "for more info"
+        send {\a}
+        send "\r"
+        expect "GNU AFFERO GENERAL PUBLIC LICENSE"
+        send "2!!7!4\r"
+        expect "0 1 0 1"
+        send {\\}
+        send "\r"
+        expect_before
+        expect eof
+        exit [lindex [wait] 3]
+        EOF
+        touch "$out"
+      '';
+
+  passthru.tests.eval = runCommand "growler-k-eval-test" { } ''
+    echo '2!!7!4' > prog.k
+    ${lib.getExe' finalAttrs.finalPackage "k"} prog.k > "$out"
+    [ "$(cat "$out")" = "0 1 0 1" ]
+  '';
+
+  meta = {
+    description = "Simple fast vector programming language, maintained fork of ngn/k";
+    homepage = "https://codeberg.org/growler/k";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "k";
+    maintainers = [ lib.maintainers.sternenseemann ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
deleted file mode 100644
index e495ae87de58..000000000000
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromCodeberg,
-  runtimeShell,
-  ncurses,
-  runCommand,
-  expect,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ngn-k";
-  version = "0-unstable-2025-11-17";
-
-  src = fetchFromCodeberg {
-    owner = "ngn";
-    repo = "k";
-    rev = "717063f24921d5aff405a39cf7643efedb5bb365";
-    hash = "sha256-rUMi+VetQc139PjbFJXlSkmYEuK5wtM6LpQ/f1tcB1s=";
-  };
-
-  postPatch = ''
-    # don't use hardcoded /bin/sh
-    for f in repl.k m.c;do
-      substituteInPlace "$f" --replace-fail "/bin/sh" "${runtimeShell}"
-    done
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
-
-  makeFlags = [ "-e" ];
-  buildFlags = [
-    "k"
-    "libk.so"
-  ];
-  checkTarget = "t";
-  doCheck = true;
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-  ];
-
-  # TODO(@sternenseemann): package bulgarian translation
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 k "$out/bin/k"
-    install -Dm755 repl.k "$out/bin/k-repl"
-    install -Dm755 libk.so "$lib/lib/libk.so"
-    install -Dm644 k.h "$dev/include/k.h"
-    install -Dm644 LICENSE -t "$out/share/ngn-k"
-    substituteInPlace "$out/bin/k-repl" \
-      --replace-fail "#!k" "#!$out/bin/k" \
-      --replace-fail '"LICENSE"' '"../share/ngn-k/LICENSE"' \
-      --replace-fail '"repl.k"~basename' '"k-repl"~basename' \
-      --replace-fail '"/usr/bin/env";"tput"' '"${lib.getExe' ncurses "tput"}"'
-    runHook postInstall
-  '';
-
-  passthru.tests.repl =
-    runCommand "ngn-k-repl-test"
-      {
-        nativeBuildInputs = [ expect ];
-        meta.timeout = 60;
-      }
-      ''
-        expect <<'EOF'
-        set timeout 60
-        spawn ${lib.getExe' finalAttrs.finalPackage "k-repl"}
-        expect_before timeout { exit 1 } eof { exit 1 }
-        expect "for more info"
-        send {\a}
-        send "\r"
-        expect "GNU AFFERO GENERAL PUBLIC LICENSE"
-        send "2!!7!4\r"
-        expect "0 1 0 1"
-        send {\\}
-        send "\r"
-        expect_before
-        expect eof
-        exit [lindex [wait] 3]
-        EOF
-        touch "$out"
-      '';
-
-  passthru.tests.eval = runCommand "ngn-k-eval-test" { } ''
-    echo '2!!7!4' > prog.k
-    ${lib.getExe' finalAttrs.finalPackage "k"} prog.k > "$out"
-    [ "$(cat "$out")" = "0 1 0 1" ]
-  '';
-
-  meta = {
-    description = "Simple fast vector programming language";
-    homepage = "https://codeberg.org/ngn/k";
-    license = lib.licenses.agpl3Only;
-    mainProgram = "k";
-    maintainers = [ lib.maintainers.sternenseemann ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d1cd028665e5..dc1c0346b6b7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1979,6 +1979,7 @@ mapAliases {
   nfstrace = throw "nfstrace has been removed, as it was broken"; # Added 2025-08-25
   nginxQuic = throw "'nginxQuic' has been removed. QUIC support is now available in the default nginx builds.";
   nginxShibboleth = throw "'nginxShibboleth' was removed. Add the shibboleth module yourself via services.nginx.modules."; # Added 2026-10-19
+  ngn-k = growler-k; # Added 2026-11-27
   ngrid = throw "'ngrid' has been removed as it has been unmaintained upstream and broken"; # Added 2025-11-15
   nh-unwrapped = throw "`nh-unwrapped` has been removed as it was no longer needed, please use `nh` directly"; # Added 2026-10-30
   nhentai = warnAlias "'nhentai' has been renamed to 'doujinshi-dl'" pkgs.doujinshi-dl; # Added 2026-08-27
