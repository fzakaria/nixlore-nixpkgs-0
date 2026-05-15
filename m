From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] putter: init at 0.1.0
Date: Fri, 15 May 2026 15:48:06 +0000
Message-ID: <520529.patch.d18316bfaf49@nixpkgs.nixlore.dev>
In-Reply-To: <520529@nixpkgs.nixlore.dev>
References: <520529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520529/commits/d18316bfaf49a7357f9fa02b930062220fba3f53
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/putter/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pu/putter/package.nix

diff --git a/pkgs/by-name/pu/putter/package.nix b/pkgs/by-name/pu/putter/package.nix
new file mode 100644
index 000000000000..33c851b02abc
--- /dev/null
+++ b/pkgs/by-name/pu/putter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromSourcehut,
+  rustPlatform,
+  nix-update-script,
+}:
+
+let
+  version = "0.1.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "putter";
+  inherit version;
+
+  src = fetchFromSourcehut {
+    owner = "~rycee";
+    repo = "putter";
+    rev = "v${version}";
+    hash = "sha256-ZCI8nf7JlTMS+L0+uTBeCIsyx21FjRhP9iT+Kebqgu4=";
+  };
+
+  cargoHash = "sha256-36f4f+3vf0ZknmSwe3oNOxPgexTjizXQ73Ac3JeG6ZU=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Symlink or copy files according to a JSON manifest";
+    mainProgram = "putter";
+    homepage = "https://git.sr.ht/~rycee/putter";
+    changelog = "https://git.sr.ht/~rycee/putter/refs/${version}";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ rycee ];
+    platforms = lib.platforms.unix;
+  };
+}
