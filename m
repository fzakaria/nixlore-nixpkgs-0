From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/systems: Add IEEE longdouble format
Date: Mon, 11 Aug 2025 13:43:43 +0000
Message-ID: <432809.patch.7425ef5eef9a@nixpkgs.nixlore.dev>
In-Reply-To: <432809@nixpkgs.nixlore.dev>
References: <432809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432809/commits/7425ef5eef9a013e5d062c01cc2dceb137b10003
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix |  2 ++
 lib/systems/parse.nix   | 30 ++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 60fa5832efa9..3312bbb95bc1 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -348,6 +348,8 @@ let
 
         darwinArch = parse.darwinArch final.parsed.cpu;
 
+        IEEE_format = parse.IEEE_format final.parsed.cpu;
+
         darwinPlatform =
           if final.isMacOS then
             "macos"
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0dfd91b7bb76..bbd01639fcc3 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -926,6 +926,36 @@ rec {
 
   darwinArch = cpu: if cpu.name == "aarch64" then "arm64" else cpu.name;
 
+  IEEE_format =
+    cpu:
+    builtins.getAttr cpu.name {
+      "aarch64" = "binary64";
+      "armv5tel" = "binary64";
+      "armv6l" = "binary64";
+      "armv7a" = "binary64";
+      "armv7l" = "binary64";
+      "arm" = "binary64";
+      "arm64" = "binary128";
+      "avr" = "binary32";
+      "i686" = "x87_extended";
+      "loongarch64" = "binary64"; # not well documented; usually binary64
+      "m68k" = "binary64"; # classic m68k is big-endian
+      "microblaze" = "binary64";
+      "microblazeel" = "binary64";
+      "wasm32" = "binary64";
+      "mips" = "binary64";
+      "mips64" = "binary64";
+      "mips64el" = "binary64";
+      "mipsel" = "binary64";
+      "powerpc64" = "binary64"; # on modern Linux (POWER9+)
+      "powerpc64le" = "binary64"; # recent distros switched to IEEE quad
+      "riscv32" = "binary64";
+      "riscv64" = "binary64"; # if quad ext enabled; otherwise double
+      "s390" = "binary64";
+      "s390x" = "binary64";
+      "x86_64" = "x87_extended";
+    };
+
   doubleFromSystem =
     {
       cpu,
