From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xdg-desktop-portal-termfilepickers: init at 1.0.1
Date: Sun, 04 Oct 2026 22:48:09 +0000
Message-ID: <570308.patch.38789c3a777d@nixpkgs.nixlore.dev>
In-Reply-To: <570308@nixpkgs.nixlore.dev>
References: <570308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570308/commits/38789c3a777d27bf185cd4a66745a45293109e96
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../package.nix                               | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-termfilepickers/package.nix

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilepickers/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilepickers/package.nix
new file mode 100644
index 000000000000..6ae2fcc89a42
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilepickers/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nushell,
+  yazi,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xdg-desktop-portal-termfilepickers";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Guekka";
+    repo = "xdg-desktop-portal-termfilepickers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bo9zZzzAq+0mJEby1lW6c4/QEp5KwfOFncBJYj/AqCY=";
+  };
+
+  cargoHash = "sha256-RHBXifAMB5Rqk0UXOMtGd71DLcAGRUW7w1ADZw748Q4=";
+
+  # for patchShebangs on the nushell wrapper scripts
+  buildInputs = [ nushell ];
+
+  postPatch = ''
+    substituteInPlace data/share/wrappers/yazi-{open,save}-file.nu \
+      --replace-fail '"yazi"' '"${lib.getExe yazi}"'
+  '';
+
+  postInstall = ''
+    cp -r data/share $out/share
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "xdg-desktop-portal FileChooser backend for picking files with a terminal file manager";
+    homepage = "https://github.com/Guekka/xdg-desktop-portal-termfilepickers";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ anish ];
+    mainProgram = "xdg-desktop-portal-termfilepickers";
+    platforms = lib.platforms.linux;
+  };
+})
