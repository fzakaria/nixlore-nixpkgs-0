From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fbpad: init at 05
Date: Mon, 29 Jun 2026 14:17:52 +0000
Message-ID: <536675.patch.59224c303b16@nixpkgs.nixlore.dev>
In-Reply-To: <536675@nixpkgs.nixlore.dev>
References: <536675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536675/commits/59224c303b160770e7789a788fb0eab8234d6ced
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbpad/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/fb/fbpad/package.nix

diff --git a/pkgs/by-name/fb/fbpad/package.nix b/pkgs/by-name/fb/fbpad/package.nix
new file mode 100644
index 000000000000..6d661f824885
--- /dev/null
+++ b/pkgs/by-name/fb/fbpad/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fbpad";
+  version = "05";
+
+  src = fetchFromGitHub {
+    owner = "aligrudi";
+    repo = "fbpad";
+    tag = finalAttrs.version;
+    hash = "sha256-Tue5bwTNBi3HaWtrY8Prv6kehpxsZeqlwW8ENYtFPj0=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 fbpad $out/bin/fbpad
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A Linux framebuffer terminal emulator";
+    homepage = "https://github.com/aligrudi/fbpad";
+    mainProgram = "fbpad";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
