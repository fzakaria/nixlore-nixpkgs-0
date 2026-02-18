From: "Scandiravian" <nixos@scandiravian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mdbook-linkcheck2: init at 0.11
Date: Wed, 18 Feb 2026 11:39:37 +0000
Message-ID: <491741.patch.5b372639a629@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741/commits/5b372639a62991e8b9ba74f52c500fea204db994
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-linkcheck2/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-linkcheck2/package.nix

diff --git a/pkgs/by-name/md/mdbook-linkcheck2/package.nix b/pkgs/by-name/md/mdbook-linkcheck2/package.nix
new file mode 100644
index 000000000000..d7375d7ded59
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-linkcheck2/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  testers,
+  mdbook-linkcheck2,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdbook-linkcheck2";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "marxin";
+    repo = "mdbook-linkcheck2";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-SvheBEIWiL1zdYeMQalbBeAQC86DycqV1/PTA+0S7Gg=";
+  };
+
+  cargoHash = "sha256-s4nvVHl/bViIxZfqc4SxSnCCYIY/hxy0C7f2/9ztqts=";
+
+  doCheck = false; # tries to access network to test broken web link functionality
+
+  passthru.tests.version = testers.testVersion { package = mdbook-linkcheck2; };
+
+  meta = {
+    description = "Backend for mdbook which will check your links for you";
+    mainProgram = "mdbook-linkcheck2";
+    homepage = "https://github.com/marxin/mdbook-linkcheck2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      scandiravian
+    ];
+  };
+})
