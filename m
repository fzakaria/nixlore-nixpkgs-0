From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandora-box: init at 0.23.0
Date: Wed, 19 Aug 2026 06:29:07 +0000
Message-ID: <554193.patch.d96a27ac0d5f@nixpkgs.nixlore.dev>
In-Reply-To: <554193@nixpkgs.nixlore.dev>
References: <554193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554193/commits/d96a27ac0d5f01fee0bba26aa56c2c48a38fb3b1
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandora-box/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pa/pandora-box/package.nix

diff --git a/pkgs/by-name/pa/pandora-box/package.nix b/pkgs/by-name/pa/pandora-box/package.nix
new file mode 100644
index 000000000000..d6a3bdbdb78e
--- /dev/null
+++ b/pkgs/by-name/pa/pandora-box/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pandora-box";
+  version = "0.23.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    pname = "pandora_box";
+    inherit version;
+    hash = "sha256-obmo4+7yzWoCquViTnuOYxP0GDjGFwDquUYcR8Oy0uQ=";
+  };
+
+  cargoHash = "sha256-zH/5pqVOFBs2qAMwDQg0SM4tACWV+eP/4C9FJLZbJ5Y=";
+
+  # Tests are integration tests that exercise the sydbox sandbox and require
+  # a real system environment; they cannot run inside the Nix build sandbox.
+  doCheck = false;
+
+  meta = {
+    description = "Syd's log inspector & profile writer";
+    homepage = "https://man.exherbo.org";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      mio
+    ];
+    mainProgram = "pandora";
+    platforms = lib.platforms.linux;
+  };
+}
