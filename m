From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 2048-c: init at 1.0.3
Date: Thu, 25 Sep 2025 18:13:36 +0000
Message-ID: <446111.patch.be5a2c39aec0@nixpkgs.nixlore.dev>
In-Reply-To: <446111@nixpkgs.nixlore.dev>
References: <446111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446111/commits/be5a2c39aec06debb80c3f1d412b515fcc8de36c
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_2/_2048-c/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/_2/_2048-c/package.nix

diff --git a/pkgs/by-name/_2/_2048-c/package.nix b/pkgs/by-name/_2/_2048-c/package.nix
new file mode 100644
index 000000000000..57fafe24958c
--- /dev/null
+++ b/pkgs/by-name/_2/_2048-c/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "2048-c";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "mevdschee";
+    repo = "2048.c";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ohpHkxPytxH+De/OT0wY7Y2saJeQaT9NIujiOajOz0Y=";
+  };
+
+  doCheck = true;
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Console version of the game 2048 implemented in C";
+    homepage = "https://github.com/mevdschee/2048.c";
+    changelog = "https://github.com/mevdschee/2048.c/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "2048";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
