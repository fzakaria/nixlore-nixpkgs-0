From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diesel-guard: init at 0.12.0
Date: Fri, 24 Jul 2026 19:15:27 +0000
Message-ID: <545353.patch.60f5e2512e6d@nixpkgs.nixlore.dev>
In-Reply-To: <545353@nixpkgs.nixlore.dev>
References: <545353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545353/commits/60f5e2512e6d72459ba1133de46805e42aa632f0
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-guard/package.nix | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/di/diesel-guard/package.nix

diff --git a/pkgs/by-name/di/diesel-guard/package.nix b/pkgs/by-name/di/diesel-guard/package.nix
new file mode 100644
index 000000000000..ec69de2f339c
--- /dev/null
+++ b/pkgs/by-name/di/diesel-guard/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchCrate,
+  nix-update-script,
+  diesel-guard,
+  testers,
+  libpq,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "diesel-guard";
+  version = "0.12.0";
+
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) version;
+    crateName = "diesel-guard";
+    hash = "sha256-sU6qKWlR44m19MeOEO/8L8R8dUJCUq6NbA4D3uJ15bM=";
+  };
+
+  cargoHash = "sha256-ZKJZnvv0EcGCljpjAVor9vt/eeN9ferw67z/RPTCcVU=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ libpq ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = diesel-guard; };
+  };
+
+  meta = {
+    description = "Linter for dangerous Postgres migration patterns in Diesel and SQLx";
+    homepage = "https://github.com/ayarotsky/diesel-guard";
+    changelog = "https://github.com/ayarotsky/diesel-guard/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Dietr1ch ];
+    mainProgram = "diesel-guard";
+  };
+})
