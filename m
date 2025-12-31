From: "saylesss88" <saylesss87@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-rss-feed: init at 1.3.0
Date: Wed, 31 Dec 2025 13:49:42 +0000
Message-ID: <475605.patch.e1995060757f@nixpkgs.nixlore.dev>
In-Reply-To: <475605@nixpkgs.nixlore.dev>
References: <475605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475605/commits/e1995060757fcc441c5ba30514a50acc2ecf5e35
X-GitHub-Login: saylesss88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-rss-feed/package.nix

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
new file mode 100644
index 000000000000..dfe10860cce8
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-rss-feed";
+  version = "1.3.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-zeI5O4qdQEhh3qmOhT4s3Jdw2GLuWsNjwimchEM1wCU=";
+  };
+
+  cargoHash = "sha256-0+Fe/NJZby0ygSRJLz1WWoG9B5dZmluoXVqzQPtBXSc=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "mdBook preprocessor that generates RSS, Atom, and JSON feeds with rich HTML previews, optional full-content entries, and pagination support";
+    mainProgram = "mdbook-rss-feed";
+    homepage = "https://crates.io/crates/mdbook-rss-feed";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.saylesss88 ];
+  };
+}
