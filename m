From: "KristijanZic" <kristijan.zic@10x.engineering>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drydock: init at 1.1.1
Date: Wed, 05 Aug 2026 18:51:28 +0000
Message-ID: <549628.patch.13834ccce43b@nixpkgs.nixlore.dev>
In-Reply-To: <549628@nixpkgs.nixlore.dev>
References: <549628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549628/commits/13834ccce43b042669269ff8e262a869674de843
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drydock/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/dr/drydock/package.nix

diff --git a/pkgs/by-name/dr/drydock/package.nix b/pkgs/by-name/dr/drydock/package.nix
new file mode 100644
index 000000000000..209c3f2876ae
--- /dev/null
+++ b/pkgs/by-name/dr/drydock/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  git,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "drydock";
+  version = "1.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yetidevworks";
+    repo = "drydock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R0mFtrqIQ4aIa30YW8dwqGVYm2wyL5UyTDZwwCICeLg=";
+  };
+
+  cargoHash = "sha256-tpZx7bWk6NwuSqtPXCn0Iqdng3YhB9QXVmj4cibK/68=";
+
+  nativeCheckInputs = [ git ];
+
+  checkFlags = [
+    # relies on fs watching and timeouts which are flaky in the Nix sandbox
+    "--skip=watch::tests::a_real_edit_reaches_the_callback"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "drydock";
+    description = "A live TUI dashboard for a fleet of git repos";
+    longDescription = ''
+      What's uncommitted, unpushed, and unreleased across every repo you own.
+
+      A drydock is where vessels sit while work is done on them, before they go back out.
+      If you keep dozens or hundreds of checkouts on disk and lose track of which ones
+      still have work sitting in them, this tells you, in one screen, live.
+    '';
+    homepage = "https://github.com/yetidevworks/drydock";
+    downloadPage = "https://yetidevworks.com/drydock";
+    changelog = "https://github.com/yetidevworks/drydock/releases#release-v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    identifiers = {
+      cpeParts = lib.meta.cpeFullVersionWithVendor "yetidevworks" finalAttrs.version;
+      purlParts = {
+        type = "github";
+        namespace = "yetidevworks";
+        name = "drydock";
+        version = finalAttrs.version;
+      };
+    };
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ KristijanZic ];
+  };
+})
