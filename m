From: "Peter Bittner" <peter@painless.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nautilus-my-computer: init at 0.13.4
Date: Fri, 16 Oct 2026 11:00:50 +0000
Message-ID: <574799.patch.e86356d3f34f@nixpkgs.nixlore.dev>
In-Reply-To: <574799@nixpkgs.nixlore.dev>
References: <574799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574799/commits/e86356d3f34f8608cd749299b09c2ad47fec22bb
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hardcode-gsettings.patch                  | 15 +++++
 .../na/nautilus-my-computer/package.nix       | 57 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/na/nautilus-my-computer/hardcode-gsettings.patch
 create mode 100644 pkgs/by-name/na/nautilus-my-computer/package.nix

diff --git a/pkgs/by-name/na/nautilus-my-computer/hardcode-gsettings.patch b/pkgs/by-name/na/nautilus-my-computer/hardcode-gsettings.patch
new file mode 100644
index 000000000000..37ba9970a7d0
--- /dev/null
+++ b/pkgs/by-name/na/nautilus-my-computer/hardcode-gsettings.patch
@@ -0,0 +1,15 @@
+diff --git a/nautilus_my_computer/main.py b/nautilus_my_computer/main.py
+--- a/nautilus_my_computer/main.py
++++ b/nautilus_my_computer/main.py
+@@ -461,7 +461,10 @@ def _apply_native_place_visibility(
+ 
+ def _get_gsettings() -> Gio.Settings | None:
+     try:
+-        return Gio.Settings.new(SCHEMA_ID)
++        source = Gio.SettingsSchemaSource.new_from_directory(
++            "@gsettings_path@", Gio.SettingsSchemaSource.get_default(), True
++        )
++        return Gio.Settings.new_full(source.lookup(SCHEMA_ID, False), None, None)
+     except Exception:
+         return None
+ 
diff --git a/pkgs/by-name/na/nautilus-my-computer/package.nix b/pkgs/by-name/na/nautilus-my-computer/package.nix
new file mode 100644
index 000000000000..cb3908bb7dae
--- /dev/null
+++ b/pkgs/by-name/na/nautilus-my-computer/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gettext,
+  glib,
+  python3,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nautilus-my-computer";
+  version = "0.13.4";
+
+  src = fetchFromGitHub {
+    owner = "yannmasoch";
+    repo = "nautilus-my-computer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5Pjd6L6sig/ZM8m3Y/13DSbppF11x3hvMlMsu+8kU50=";
+  };
+
+  patches = [ ./hardcode-gsettings.patch ];
+
+  postPatch = ''
+    substituteInPlace nautilus_my_computer/main.py \
+      --subst-var-by gsettings_path ${glib.makeSchemaPath "$out" "$name"}
+    substituteInPlace nautilus-my-computer.py \
+      --replace-fail 'sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))' \
+        'sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
+    sys.path.append("${python3.pkgs.pycairo}/${python3.sitePackages}")'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gettext
+    glib
+    python3
+  ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nautilus extension that adds a Computer view with drives, partitions and network locations";
+    homepage = "https://github.com/yannmasoch/nautilus-my-computer";
+    changelog = "https://github.com/yannmasoch/nautilus-my-computer/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bittner
+      yannmasoch
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
