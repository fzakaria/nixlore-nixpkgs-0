From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldr-lint: init at 0.0.22
Date: Thu, 14 May 2026 18:16:02 +0000
Message-ID: <520164.patch.df8506f97eb2@nixpkgs.nixlore.dev>
In-Reply-To: <520164@nixpkgs.nixlore.dev>
References: <520164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520164/commits/df8506f97eb2fdf52a4931b7d55034f675df5f16
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldr-lint/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/tl/tldr-lint/package.nix

diff --git a/pkgs/by-name/tl/tldr-lint/package.nix b/pkgs/by-name/tl/tldr-lint/package.nix
new file mode 100644
index 000000000000..89a10fa0c76a
--- /dev/null
+++ b/pkgs/by-name/tl/tldr-lint/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "tldr-lint";
+  version = "0.0.22";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tldr-pages";
+    repo = "tldr-lint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bqgK82UfmDCj/sRGEFWZx19G9eU/R55iCuO1PAct0Gg=";
+  };
+
+  npmDepsHash = "sha256-N+tYI0YmY7240yx7v+JjJdzx0ha4RoF9BuCMK5s2tlo=";
+
+  dontNpmBuild = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linting tool to validate tldr pages";
+    homepage = "https://github.com/tldr-pages/tldr-lint";
+    changelog = "https://github.com/tldr-pages/tldr-lint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "tldr-lint";
+    platforms = lib.platforms.all;
+  };
+})
