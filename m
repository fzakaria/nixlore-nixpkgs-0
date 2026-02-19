From: "Mr.Banana Egg" <183596302+Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Add support for GTK-NOCSD
Date: Thu, 19 Feb 2026 04:24:36 +0000
Message-ID: <491971.patch.191e2ee0d91e@nixpkgs.nixlore.dev>
In-Reply-To: <491971@nixpkgs.nixlore.dev>
References: <491971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491971/commits/191e2ee0d91eefbc37e456b99cc8bcebd9dd7107
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-nocsd/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtk-nocsd/package.nix

diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
new file mode 100644
index 000000000000..9a48b88fe819
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-nocsd/package.nix
@@ -0,0 +1,53 @@
+{
+stdenv,
+gtk3,
+libadwaita,
+glib,
+gobject-introspection,
+pkg-config,
+fetchFromGitea,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtk-nocsd";
+  # No real version using current commit as version.
+  version = "1.5.0";
+src = fetchFromGitea {
+  domain = "codeberg.org";
+  owner = "MorsMortium";
+  repo = "GTK-NoCSD";
+  rev = "807bcbfc19e7970d0e842e99e444ce55a87b3b85";
+  hash = "sha256-5pCDNmN9i+5tsfx2n7WrgNyXA2lGYLuU0ZlsVv/yZ7E=";
+};
+
+nativeBuildInputs = [ pkg-config ];
+
+buildInputs = [
+    gtk3
+    libadwaita
+    glib
+    gobject-introspection
+];
+buildPhase = ''
+  runHook preBuild
+$CC -fPIC -shared ./Source/GTK-NoCSD.c -o libgtk-nocsd.so.0 \
+	-Wl,-soname,libgtk-nocsd.so.0 \
+	$(pkg-config --cflags libadwaita-1) \
+	$(pkg-config --cflags --libs gobject-2.0 gio-2.0)
+  runHook postBuild
+'';
+installPhase = ''
+  runHook preInstall
+  mkdir -p $out/lib
+  cp libgtk-nocsd.so.0 $out/lib/
+    runHook postInstall
+  '';
+meta = {
+    description = "An LD_PRELOAD library to disable CSD in GTK3/4, LibHandy, and LibAdwaita apps.";
+    homepage = "https://codeberg.org/MorsMortium/GTK-NoCSD.git";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mr-banana-egg ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
+
