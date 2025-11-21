From: "Dhananjay Balan" <mail@dbalan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: ptp-trace at 0.22
Date: Fri, 21 Nov 2025 19:48:13 +0000
Message-ID: <463842.patch.29dfc7784782@nixpkgs.nixlore.dev>
In-Reply-To: <463842@nixpkgs.nixlore.dev>
References: <463842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463842/commits/29dfc77847829fc18124b77339e0dc4421516713
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptp-trace/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pt/ptp-trace/package.nix

diff --git a/pkgs/by-name/pt/ptp-trace/package.nix b/pkgs/by-name/pt/ptp-trace/package.nix
new file mode 100644
index 000000000000..e8ed1ddc2c78
--- /dev/null
+++ b/pkgs/by-name/pt/ptp-trace/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ptp-trace";
+  version = "0.22";
+
+  src = fetchFromGitHub {
+    owner = "holoplot";
+    repo = "ptp-trace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HoaiV48Np33ti8BUUeUd0qNQK+x7xa1RHZPnf/Ms4gI=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-cCEtHCN3F7KjJM24Oko5+pkt51wDH5siLObwwwoWe2w=";
+
+  postPatch = ''
+    # upstream uses git-describe for version, falls back to stale cargo PKGVERSION
+    substituteInPlace build.rs \
+      --replace-fail 'env::var("CARGO_PKG_VERSION").unwrap_or_else(|_| "0.1.0".to_string())' '"v${finalAttrs.version}".to_string()' \
+      --replace-fail 'chrono::Utc::now()
+            .format("%Y-%m-%d %H:%M:%S UTC")
+            .to_string()' '"1970-01-01 00:00:00 UTC".to_string()'
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "ptp-trace";
+    description = "Terminal application to trace PTP traffic";
+    homepage = "https://github.com/holoplot/ptp-trace";
+    changelog = "https://github.com/holoplot/ptp-trace/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = [
+      lib.maintainers.dbalan
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
