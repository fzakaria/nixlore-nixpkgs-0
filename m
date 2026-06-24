From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debcraft: init at 0.9.2
Date: Wed, 24 Jun 2026 14:39:37 +0000
Message-ID: <534968.patch.8b56d4c4c263@nixpkgs.nixlore.dev>
In-Reply-To: <534968@nixpkgs.nixlore.dev>
References: <534968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534968/commits/8b56d4c4c263c532178236592da110f1c98cb8e4
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debcraft/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/de/debcraft/package.nix

diff --git a/pkgs/by-name/de/debcraft/package.nix b/pkgs/by-name/de/debcraft/package.nix
new file mode 100644
index 000000000000..02a68241fbad
--- /dev/null
+++ b/pkgs/by-name/de/debcraft/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  help2man,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "debcraft";
+  version = "0.9.2";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "debian";
+    repo = "debcraft";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-U8qWT26qno2zpfdsLqlqZg0SipvHCN6dUjUCjGuyrkY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ help2man ];
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  # debcraft ships with some scripts it'll execute inside a docker/podman container
+  # this'd patch the shebangs of the scripts executed in the container too, breaking them.
+  dontPatchShebangs = true;
+
+  postPatch = ''
+    substituteInPlace debcraft.sh --replace-fail \
+      'DEBCRAFT_LIB_DIR="/usr/share/debcraft"' \
+      "DEBCRAFT_LIB_DIR=\"$out/share/debcraft\""
+
+    # their Makefile installs in DESTDIR/usr for some reason
+    substituteInPlace Makefile --replace-fail '$(DESTDIR)/usr' '$(DESTDIR)'
+  '';
+
+  preBuild = ''
+    # the makefile runs help2man on the script, which needs it to be executable
+    # (and the shebang would need to be patched later anyways)
+    patchShebangs debcraft.sh
+  '';
+
+  meta = {
+    description = "Easy, fast and secure way to build Debian packages";
+    homepage = "https://salsa.debian.org/debian/debcraft";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.gilice ];
+    platforms = lib.platforms.unix;
+    mainProgram = "debcraft";
+  };
+})
