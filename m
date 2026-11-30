From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbookkit: init at 3.0.2
Date: Mon, 30 Nov 2026 16:56:40 +0000
Message-ID: <595667.patch.8550bc2c3532@nixpkgs.nixlore.dev>
In-Reply-To: <595667@nixpkgs.nixlore.dev>
References: <595667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595667/commits/8550bc2c35325514746e9814bc576a2eef12dc3f
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbookkit/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbookkit/package.nix

diff --git a/pkgs/by-name/md/mdbookkit/package.nix b/pkgs/by-name/md/mdbookkit/package.nix
new file mode 100644
index 000000000000..f56de088142d
--- /dev/null
+++ b/pkgs/by-name/md/mdbookkit/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdbookkit";
+  version = "3.0.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tonywu6";
+    repo = "mdbookkit";
+    # This applies to mdbook-permalinks as well
+    tag = "mdbook-rustdoc-links-v${finalAttrs.version}";
+    hash = "sha256-WvdQNVQpaHmWuj7ihLtMrnak3+uwl0r3hfBz7SG2Hfg=";
+  };
+
+  cargoHash = "sha256-d7IZQFCTX4nSy9nKArpkF2gYbLxtKr/XqUhFuDfIZ7o=";
+
+  cargoBuildFlags = [
+    "-p"
+    "mdbook-permalinks"
+    "-p"
+    "mdbook-rustdoc-links"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+  ];
+
+  # Tests either require git or internet access
+  doCheck = false;
+
+  meta = {
+    description = "Quality-of-life plugins for mdBook projects";
+    homepage = "https://docs.tonywu.dev/mdbookkit/";
+    changelog = [
+      "https://docs.tonywu.dev/mdbookkit/rustdoc-links/CHANGELOG"
+      "https://docs.tonywu.dev/mdbookkit/permalinks/CHANGELOG"
+    ];
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+})
