From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-sitemap: init at 0.1.2
Date: Wed, 26 Aug 2026 18:51:35 +0000
Message-ID: <556802.patch.c0a08176fd29@nixpkgs.nixlore.dev>
In-Reply-To: <556802@nixpkgs.nixlore.dev>
References: <556802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556802/commits/c0a08176fd29bda48fbe312cae6e18016e174909
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-sitemap/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-sitemap/package.nix

diff --git a/pkgs/by-name/md/mdbook-sitemap/package.nix b/pkgs/by-name/md/mdbook-sitemap/package.nix
new file mode 100644
index 000000000000..43a1d4df7663
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-sitemap/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  mdbook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdbook-sitemap";
+  version = "0.1.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sonneko";
+    repo = "mdbook-sitemap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-saLueA7DijUEJ978wZf8TaAh5f7Nu1fDo4+i+wFgXqA=";
+  };
+
+  cargoHash = "sha256-7Rlrrnya8axhM4r9NxyONXkVL2lQde1BCfR3o+SIz/k=";
+
+  # the tests generate a book with mdBook with a sitemap
+  # so it needs mdbook-sitemap (the built binary) to be in the $PATH
+  nativeCheckInputs = [ mdbook ];
+  preCheck = ''
+    PATH+=":$(echo "$PWD"/target/*/release)"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Renderer tool to generate a sitemap.xml file for an mdBook project";
+    homepage = "https://github.com/sonneko/mdbook-sitemap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+      pinage404
+    ];
+    mainProgram = "mdbook-sitemap";
+  };
+})
