From: "Fady Adal" <2masadel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] umka-lang: init at 1.5.4
Date: Sun, 02 Nov 2025 21:34:51 +0000
Message-ID: <457910.patch.e98bdd56d968@nixpkgs.nixlore.dev>
In-Reply-To: <457910@nixpkgs.nixlore.dev>
References: <457910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457910/commits/e98bdd56d9680e8f76201463aaf4448dd906f42a
X-GitHub-Login: f64u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umka-lang/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/um/umka-lang/package.nix

diff --git a/pkgs/by-name/um/umka-lang/package.nix b/pkgs/by-name/um/umka-lang/package.nix
new file mode 100644
index 000000000000..02e94ed1627c
--- /dev/null
+++ b/pkgs/by-name/um/umka-lang/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "umka-lang";
+  version = "1.5.4";
+
+  src = fetchFromGitHub {
+    owner = "vtereshkov";
+    repo = "umka-lang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UerEmJdD0/Hx/Pqw3NI3cZwjkX9lRWqI5rL0GGYKFwc=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "RANLIB                = libtool -static -o" "RANLIB = ar -cru"
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isx86) ''
+    substituteInPlace Makefile \
+      --replace-fail "-malign-double" ""
+  '';
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = {
+    description = "Statically typed embeddable scripting language";
+    homepage = "https://github.com/vtereshkov/umka-lang";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ f64u ];
+    mainProgram = "umka";
+  };
+})
