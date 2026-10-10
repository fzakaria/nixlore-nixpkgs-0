From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unar: add setupHook
Date: Sat, 10 Oct 2026 22:39:43 +0000
Message-ID: <572629.patch.8a48178bf415@nixpkgs.nixlore.dev>
In-Reply-To: <572629@nixpkgs.nixlore.dev>
References: <572629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572629/commits/8a48178bf4153b95dd41815711484624e949b9b7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unar/package.nix   | 2 ++
 pkgs/by-name/un/unar/setup-hook.sh | 5 +++++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/un/unar/setup-hook.sh

diff --git a/pkgs/by-name/un/unar/package.nix b/pkgs/by-name/un/unar/package.nix
index 83c54ad867a5..ef4558bb0e8f 100644
--- a/pkgs/by-name/un/unar/package.nix
+++ b/pkgs/by-name/un/unar/package.nix
@@ -101,6 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  setupHook = ./setup-hook.sh;
+
   meta = {
     homepage = "https://theunarchiver.com";
     description = "Archive unpacker program";
diff --git a/pkgs/by-name/un/unar/setup-hook.sh b/pkgs/by-name/un/unar/setup-hook.sh
new file mode 100644
index 000000000000..7f3155deec43
--- /dev/null
+++ b/pkgs/by-name/un/unar/setup-hook.sh
@@ -0,0 +1,5 @@
+unpackCmdHooks+=(_tryUnar)
+_tryUnar() {
+    if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
+    unar "$curSrc" >/dev/null
+}
