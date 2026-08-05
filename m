From: "Albert Larsan" <albertlarsan@albertlarsan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kener: init at 4.1.2
Date: Wed, 05 Aug 2026 11:45:12 +0000
Message-ID: <549506.patch.3355d9161fdc@nixpkgs.nixlore.dev>
In-Reply-To: <549506@nixpkgs.nixlore.dev>
References: <549506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549506/commits/3355d9161fdce48d390f7275ff1c6e0cd7f6fb29
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kener/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ke/kener/package.nix

diff --git a/pkgs/by-name/ke/kener/package.nix b/pkgs/by-name/ke/kener/package.nix
new file mode 100644
index 000000000000..4a7f2bd83b8f
--- /dev/null
+++ b/pkgs/by-name/ke/kener/package.nix
@@ -0,0 +1,48 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  nodejs,
+}:
+
+buildNpmPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "kener";
+  version = "4.1.2";
+
+  src = fetchFromGitHub {
+    owner = "rajnandan1";
+    repo = "kener";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+G0RBzSKu3RPvTAAkHtL7KMaNkCUDsawr6Qgyk7BXfo=";
+  };
+
+  npmDepsHash = "sha256-QnsR46mhakCLXqaCBEIZYMTGj3puqLPs4inyV/ZFwAY=";
+  postFixup = ''
+    makeWrapper ${nodejs}/bin/node $out/bin/kener-server \
+      --add-flags $out/lib/node_modules/kener/build/main.js \
+      --chdir $out/lib/node_modules/kener
+  '';
+  postInstall = ''
+    # The build dir is not picked up by `npm pack`. Let’s copy it manually.
+    cp -r build $out/lib/node_modules/kener/
+    # This is needed because kener relies on type stripping for db migration and seeding.
+    # But type stripping cannot occur if the caconical path contains `node_modules` anywhere, which
+    # the default installed path contains. So we move the built artifacts from the standard path to
+    # another, and add a symlink back, to not break anything.
+    mv $out/lib/node_modules/kener $out/lib
+    ln -s $out/lib/kener $out/lib/node_modules/kener
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern, open-source status page application built with Node.js";
+    homepage = "https://kener.ing";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ albertlarsan68 ];
+    mainProgram = "kener-server";
+  };
+})
