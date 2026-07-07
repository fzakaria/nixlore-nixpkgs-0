From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fedpkg: init at 1.47
Date: Tue, 07 Jul 2026 07:59:27 +0000
Message-ID: <539188.patch.7a6146de0dd2@nixpkgs.nixlore.dev>
In-Reply-To: <539188@nixpkgs.nixlore.dev>
References: <539188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539188/commits/7a6146de0dd22aa7ca43ea08ff2964cb2869720a
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/fe/fedpkg/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fe/fedpkg/package.nix

diff --git a/pkgs/by-name/fe/fedpkg/package.nix b/pkgs/by-name/fe/fedpkg/package.nix
new file mode 100644
index 000000000000..a7a76555395e
--- /dev/null
+++ b/pkgs/by-name/fe/fedpkg/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchgit,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "fedpkg";
+  version = "1.47";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://forge.fedoraproject.org/packaging/fedpkg";
+    tag = finalAttrs.version;
+    hash = "sha256-8vWiBm7Bp3pOv1tqhM9TKi0VubSaUMpUe5LUT1FZVRk=";
+  };
+
+  # fedpkg defaults to reading its config from /etc/rpkg, point it at the
+  # copy installed into the store so the CLI works without extra setup.
+  postPatch = ''
+    substituteInPlace fedpkg/__main__.py \
+      --replace-fail "'/etc/rpkg/%s.conf'" "'$out/etc/rpkg/%s.conf'"
+  '';
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    bodhi-client
+    distro
+    gitpython
+    openidc-client
+    packaging
+    python-bugzilla
+    requests
+    rpkg
+  ];
+
+  pythonImportsCheck = [
+    "fedpkg"
+  ];
+
+  meta = {
+    description = "Fedora plugin to rpkg to manage package sources in a git repository";
+    homepage = "https://forge.fedoraproject.org/packaging/fedpkg";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "fedpkg";
+  };
+})
