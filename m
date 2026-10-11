From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbirds: init at 1.6.0
Date: Sun, 11 Oct 2026 08:19:17 +0000
Message-ID: <572737.patch.af4138fe50ae@nixpkgs.nixlore.dev>
In-Reply-To: <572737@nixpkgs.nixlore.dev>
References: <572737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572737/commits/af4138fe50aef3b4662edc6a0ddface0e8bd3ee6
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbirds/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/cb/cbirds/package.nix

diff --git a/pkgs/by-name/cb/cbirds/package.nix b/pkgs/by-name/cb/cbirds/package.nix
new file mode 100644
index 000000000000..08aadf84aa77
--- /dev/null
+++ b/pkgs/by-name/cb/cbirds/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cbirds";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "clainstone";
+    repo = "cbirds";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MMctTFtEUYt3xn7gFYWcMlRFLkFXW+wu6/hTtTkO6Og=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  doCheck = true;
+  checkTarget = "test";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Flock of birds (Craig Reynolds' boids) in your terminal";
+    homepage = "https://github.com/clainstone/cbirds";
+    changelog = "https://github.com/clainstone/cbirds/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tbutter ];
+    mainProgram = "cbirds";
+    platforms = lib.platforms.unix;
+  };
+})
