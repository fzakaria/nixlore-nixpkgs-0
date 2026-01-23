From: "Luana" <luana@luana.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catask: init at 2.7.0
Date: Fri, 23 Jan 2026 20:35:08 +0000
Message-ID: <483167.patch.ee3f8f270b1a@nixpkgs.nixlore.dev>
In-Reply-To: <483167@nixpkgs.nixlore.dev>
References: <483167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483167/commits/ee3f8f270b1a874a2ed0f4c38fc77a706b6f5086
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catask/package.nix | 80 ++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ca/catask/package.nix

diff --git a/pkgs/by-name/ca/catask/package.nix b/pkgs/by-name/ca/catask/package.nix
new file mode 100644
index 000000000000..3aef1c49d0d2
--- /dev/null
+++ b/pkgs/by-name/ca/catask/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  python3Packages,
+  postgresql,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "catask";
+  version = "2.7.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "catask-org";
+    repo = "catask";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-aX93g1sFg93uR6XoO5OZ6kRy9kRVd6RCOBviS1zA/Ig=";
+  };
+
+  propagatedBuildInputs = [
+    (python3Packages.python.withPackages (
+      ps: with ps; [
+        flask
+        gunicorn
+        markupsafe
+        pillow
+        python-dotenv
+        psycopg
+        humanize
+        mistune
+        bleach
+        pathlib2
+        flask-babel
+        flask-compress
+        requests
+        yoyo-migrations
+        ago
+        lupa
+        authlib
+        sentry-sdk
+        mastodon-py
+      ]
+    ))
+    postgresql
+    makeWrapper
+  ];
+
+  installPhase = ''
+    mkdir -p $out/share/catask
+    cp -R * -t $out/share/catask
+  '';
+
+  # Semi-opinionated script to allow running, more configuration is available in the NixOS module
+  preFixup = ''
+    makeWrapper "${lib.getExe python3Packages.gunicorn}" "$out/bin/catask" \
+      --add-flags "-w" \
+      --add-flags "4" \
+      --add-flags "--pythonpath" \
+      --add-flags "$out/share/catask" \
+      --add-flags "app:app" \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"
+
+      makeWrapper "${lib.getExe python3Packages.flask}" "$out/bin/catask-init-db" \
+      --chdir "$out/share/catask" \
+      --add-flags "init-db" \
+      --set-default PYTHONDONTWRITEBYTECODE "true" \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"
+  '';
+
+  meta = {
+    description = "CatAsk is a simple & easy to use Q&A software that makes answering questions easier.";
+    homepage = "https://catask.org/";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.luNeder ];
+    mainProgram = "catask";
+  };
+})
