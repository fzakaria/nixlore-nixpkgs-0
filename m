From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aop: init at 0.6
Date: Thu, 08 Jan 2026 01:05:08 +0000
Message-ID: <477920.patch.37580792b01e@nixpkgs.nixlore.dev>
In-Reply-To: <477920@nixpkgs.nixlore.dev>
References: <477920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477920/commits/37580792b01e8bbe9636cde384a46b99d2ed1991
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aop/package.nix | 63 +++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ao/aop/package.nix

diff --git a/pkgs/by-name/ao/aop/package.nix b/pkgs/by-name/ao/aop/package.nix
new file mode 100644
index 000000000000..45012536e089
--- /dev/null
+++ b/pkgs/by-name/ao/aop/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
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
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ ncurses ];
+
+  postPatch = ''
+    substituteInPlace aop.c \
+      --replace-fail \
+        'char ch, field[25][81], tmp[96], *lastword = "Bye.";' \
+        'char ch, field[25][81], tmp[256], *lastword = "Bye.";' \
+      --replace-fail \
+        'snprintf(tmp, 96, "/usr/local/share/aop/aop-level-%02d.txt", level);' \
+        'snprintf(tmp, 256, "${placeholder "out"}/share/aop/aop-level-%02d.txt", level);'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 aop -t "$out/bin"
+    install -Dm644 aop-level-*.txt -t "$out/share/aop"
+    install -Dm644 README -t "$out/share/doc/aop"
+    install -Dm644 COPYING -t "$out/share/licenses/aop"
+
+    runHook postInstall
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkPhase = ''
+    runHook preCheck
+
+    output="$(./aop -h 2>&1 || :)"
+    grep -Fq "Usage:" <<<"$output"
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Tiny curses arcade game in 64 lines of C";
+    homepage = "https://raffi.at/view/code/aop";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "aop";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
