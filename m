From: "Geoffry Song" <goffrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oo7-git-credential: init at 0.7.1 (inherited from oo7)
Date: Sun, 08 Nov 2026 23:30:42 +0000
Message-ID: <585177.patch.b956f68bc7d0@nixpkgs.nixlore.dev>
In-Reply-To: <585177@nixpkgs.nixlore.dev>
References: <585177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585177/commits/b956f68bc7d067a5004431db91e6a365d5bccbf6
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/oo/oo7-git-credential/package.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/oo/oo7-git-credential/package.nix

diff --git a/pkgs/by-name/oo/oo7-git-credential/package.nix b/pkgs/by-name/oo/oo7-git-credential/package.nix
new file mode 100644
index 000000000000..73663fe9ade1
--- /dev/null
+++ b/pkgs/by-name/oo/oo7-git-credential/package.nix
@@ -0,0 +1,25 @@
+{
+  oo7,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oo7-git-credential";
+  inherit (oo7) version src cargoDeps;
+
+  buildAndTestSubdir = "git-credential";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (oo7.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+    description = "${oo7.meta.description} (git-credential helper)";
+    mainProgram = "git-credential-oo7";
+  };
+})
