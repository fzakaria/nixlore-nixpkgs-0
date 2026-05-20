From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aop: init at 0.6
Date: Wed, 20 May 2026 17:48:58 +0000
Message-ID: <522314.patch.54f43b809b86@nixpkgs.nixlore.dev>
In-Reply-To: <522314@nixpkgs.nixlore.dev>
References: <522314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522314/commits/54f43b809b86954bbaf2c056e286db866c74aa09
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aop/package.nix | 48 +++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ao/aop/package.nix

diff --git a/pkgs/by-name/ao/aop/package.nix b/pkgs/by-name/ao/aop/package.nix
new file mode 100644
index 000000000000..55448f6aea33
--- /dev/null
+++ b/pkgs/by-name/ao/aop/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aop";
+  version = "0.6";
+
+  src = fetchurl {
+    url = "https://raffi.at/code/aop/aop-${finalAttrs.version}.tar.gz";
+    hash = "sha256-aKi2uPCCFrMYldU299xL6xN6eH/RcJbaLUb9hjSX9lo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [ ncurses ];
+
+  postPatch = ''
+    substituteInPlace aop.c \
+        --replace-fail "/usr/local/share/aop" \
+                        "$out/share/aop"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 aop $out/bin/aop
+
+    install -d $out/share/aop
+
+    install -m644 *.txt $out/share/aop/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "64-line ncurses based arcade game";
+    homepage = "https://raffi.at/view/code/aop";
+    mainProgram = "aop";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
