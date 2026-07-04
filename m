From: "Jonas Carpay" <jonascarpay@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freqle: init at 0.1.0
Date: Sat, 04 Jul 2026 03:05:24 +0000
Message-ID: <538294.patch.f40e1287c318@nixpkgs.nixlore.dev>
In-Reply-To: <538294@nixpkgs.nixlore.dev>
References: <538294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538294/commits/f40e1287c318f93583da11df68fcaade54f4a7c0
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freqle/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/fr/freqle/package.nix

diff --git a/pkgs/by-name/fr/freqle/package.nix b/pkgs/by-name/fr/freqle/package.nix
new file mode 100644
index 000000000000..470c08349885
--- /dev/null
+++ b/pkgs/by-name/fr/freqle/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "freqle";
+  version = "0.1.0";
+  __structuredAttrs = true;
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-1LL1C9jYPjboGgz0z7AdWeMZR7DApCDlQ8Cj7I+iADY=";
+  };
+  cargoHash = "sha256-VeI2jyq7EXpjIT4e6nuTXj8z5ANoZyfxd27k/4ZaY7k=";
+
+  meta = {
+    description = "Simple CLI frecency history";
+    homepage = "https://github.com/jonascarpay/freqle";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jonascarpay ];
+    mainProgram = "freqle";
+  };
+
+})
