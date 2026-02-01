From: "holly" <oliviafloof@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] breakrs: init at 0.2.1
Date: Sun, 01 Feb 2026 10:41:05 +0000
Message-ID: <485893.patch.24e5e79bd233@nixpkgs.nixlore.dev>
In-Reply-To: <485893@nixpkgs.nixlore.dev>
References: <485893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485893/commits/24e5e79bd23325fb58110334721d299d981c9e2a
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breakrs/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/br/breakrs/package.nix

diff --git a/pkgs/by-name/br/breakrs/package.nix b/pkgs/by-name/br/breakrs/package.nix
new file mode 100644
index 000000000000..a2d9ba2469b2
--- /dev/null
+++ b/pkgs/by-name/br/breakrs/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "breakrs";
+  version = "0.2.1";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-SvE3EMboc1ifLsXcMTltliULaiJwiO5IgQDthhJSWYU=";
+  };
+
+  cargoHash = "sha256-AFv+9Xb/18/wbIp5QcutBkP57mn3/Pdk9rlFkGk8EZc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple, ergonomic cli to generate timed notifications";
+    homepage = "https://github.com/sqrew/breakrs";
+    changelog = "https://github.com/sqrew/breakrs/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.hollymlem ];
+    mainProgram = "breakrs";
+  };
+})
