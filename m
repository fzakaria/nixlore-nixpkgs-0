From: "emily-lavender" <emily@foggy.city>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] fennel: separate from luaPackages
Date: Fri, 09 Oct 2026 07:37:17 +0000
Message-ID: <572037.patch.db662a4a3f74@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037/commits/db662a4a3f74c3090629d6865b0078fa40c694d9
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fennel/package.nix | 65 ++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix         |  1 -
 2 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fe/fennel/package.nix

diff --git a/pkgs/by-name/fe/fennel/package.nix b/pkgs/by-name/fe/fennel/package.nix
new file mode 100644
index 000000000000..2d3e7c2acb49
--- /dev/null
+++ b/pkgs/by-name/fe/fennel/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  nix-update-script,
+  versionCheckHook,
+  lua5_5,
+  # the version of lua to use for the compiler
+  luaVersion ? lua5_5,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fennel";
+  version = "1.6.1";
+
+  src = fetchFromSourcehut {
+    owner = "~technomancy";
+    repo = "fennel";
+    tag = finalAttrs.version;
+    hash = "sha256-MLXLkRKlxqvEOogM5I4uHxnlRLjK8Pbeq9b1+kAgqFg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [
+    luaVersion
+  ];
+
+  makeFlags = [
+    "LUA=${luaVersion}/bin/lua"
+    "PREFIX=$(out)"
+  ];
+
+  doCheck = true;
+  preCheck = ''
+    rm test/irc.lua
+    # don't report test failures to the fennel irc
+    substituteInPlace test/init.lua \
+      --replace-fail ',{hooks={exit=dofile("test/irc.lua")}}' ""
+
+    # this test currently fails on lua 5.5
+    # technomancy said it should just be disabled here
+    # until it's fixed upstream
+    substituteInPlace test/fennelview.fnl \
+      --replace-fail '(t.= "1.4179134365423e+14" (view (fennel.eval "1.4179134365423e+14")))' ""
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A lisp that compiles to Lua";
+    homepage = "https://fennel-lang.org/";
+    changelog = "https://fennel-lang.org/changelog";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      misterio77
+      emily-lavender
+    ];
+    mainProgram = "fennel";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b4a8d28b051d..92e3ca2d3faa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -844,7 +844,6 @@ mapAliases {
   fcitx5-unikey = throw "'fcitx5-unikey' has been renamed to/replaced by 'qt6Packages.fcitx5-unikey'"; # Converted to throw 2025-10-27
   fcitx5-with-addons = throw "'fcitx5-with-addons' has been renamed to/replaced by 'qt6Packages.fcitx5-with-addons'"; # Converted to throw 2025-10-27
   fedifetcher = throw "'fedifetcher' has been removed because there is now a similar native feature in Mastodon."; # Added 2025-12-08
-  fennel = throw "'fennel' has been renamed to/replaced by 'luaPackages.fennel'"; # Converted to throw 2025-10-27
   fetchbower = throw "fetchbower has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   fetchmtn = throw "fetchmtn has been removed as it is not used in-tree and the only publically-readable Monotone network server might be now Monotone's source code itself (which is a bootstrapping problem). Use local checkouts or locally vendor/adapt a copy from an older Nixpkgs checkout."; # Added 2026-08-22
   fflogs = throw "fflogs has been removed because it stopped working on 2026-06-29 and was replaced by archon-lite"; # Added 2026-07-03
