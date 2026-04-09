From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: Allow usage of restricted methods
Date: Thu, 09 Apr 2026 14:08:27 +0000
Message-ID: <508334.patch.6406dd4dc653@nixpkgs.nixlore.dev>
In-Reply-To: <508334@nixpkgs.nixlore.dev>
References: <508334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508334/commits/6406dd4dc653a3a1dc8157535bf99769b1c773f3
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

java seems to want to limit loading libraries,
and whilst right now is only giving a warning,
in the future, it will block signal-cli from working.
---
 pkgs/by-name/si/signal-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index 150f56c2b132..01f51b8d2110 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -40,6 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           --set JAVA_HOME "${openjdk25_headless}" \
           --add-flags "-classpath '$out/lib/*:${libmatthew_java}/lib/jni'" \
           --add-flags "-Djava.library.path=${libmatthew_java}/lib/jni:${dbus_java}/share/java/dbus:$out/lib" \
+          --add-flags "--enable-native-access=ALL-UNNAMED" \
           --add-flags "org.asamk.signal.Main"
       ''
     else
