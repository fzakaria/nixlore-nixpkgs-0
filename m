From: "Tyler Cook" <10459406+cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] attest: init at 0.5.5
Date: Tue, 28 Apr 2026 03:00:53 +0000
Message-ID: <514299.patch.2e7c67680078@nixpkgs.nixlore.dev>
In-Reply-To: <514299@nixpkgs.nixlore.dev>
References: <514299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514299/commits/2e7c67680078a14fa2f8b3487ca5a8ad85d9efdd
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attest/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/at/attest/package.nix

diff --git a/pkgs/by-name/at/attest/package.nix b/pkgs/by-name/at/attest/package.nix
new file mode 100644
index 000000000000..3e7bf0cfa088
--- /dev/null
+++ b/pkgs/by-name/at/attest/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "attest";
+  version = "0.5.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fossable";
+    repo = "attest";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fc/kzBKuaTIZQd/RD3xWyZfpzP9eMER0FnBgouJVVZM=";
+  };
+
+  cargoHash = "sha256-RN8L5HlYshgmfEqkHAfLAnHZVqWlQ4YDyQXfICg/Dtg=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "attest";
+    description = "Dead simple test framework for the age of AI";
+    homepage = "https://github.com/fossable/attest";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ cilki ];
+  };
+})
