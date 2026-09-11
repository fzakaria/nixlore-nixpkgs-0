From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosa-backdoor-detector: init at 0.6.0
Date: Fri, 11 Sep 2026 17:20:14 +0000
Message-ID: <562347.patch.18aafa8aa344@nixpkgs.nixlore.dev>
In-Reply-To: <562347@nixpkgs.nixlore.dev>
References: <562347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562347/commits/18aafa8aa344816252c1514388d592c37d8dd17a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ro/rosa-backdoor-detector/package.nix     | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosa-backdoor-detector/package.nix

diff --git a/pkgs/by-name/ro/rosa-backdoor-detector/package.nix b/pkgs/by-name/ro/rosa-backdoor-detector/package.nix
new file mode 100644
index 000000000000..9df4928bc316
--- /dev/null
+++ b/pkgs/by-name/ro/rosa-backdoor-detector/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rosa-backdoor-detector";
+  version = "0.6.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "binsec";
+    repo = "rosa";
+    tag = finalAttrs.version;
+    hash = "sha256-LqwtJnCfWpQ3iBOPhFIIvRKHSAXp+WcuE/ixuGUcMRE=";
+  };
+
+  cargoHash = "sha256-IleXbym7nT/mFr+BDazyPrsc1ciizgnjuxgWLmHfClg=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ROSA: Finding Backdoors with Fuzzing";
+    homepage = "https://github.com/binsec/rosa";
+    changelog = "https://github.com/binsec/rosa/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rosa";
+  };
+})
