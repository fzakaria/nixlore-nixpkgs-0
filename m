From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo-hub: init at 0.10.0
Date: Wed, 07 Oct 2026 15:58:01 +0000
Message-ID: <571379.patch.f5607374a443@nixpkgs.nixlore.dev>
In-Reply-To: <571379@nixpkgs.nixlore.dev>
References: <571379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571379/commits/f5607374a4432cf286acf987feafdbb064738a53
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI Codex GPT-6.1 Sol
---
 pkgs/by-name/pa/paseo-hub/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pa/paseo-hub/package.nix

diff --git a/pkgs/by-name/pa/paseo-hub/package.nix b/pkgs/by-name/pa/paseo-hub/package.nix
new file mode 100644
index 000000000000..ba91c1b9a174
--- /dev/null
+++ b/pkgs/by-name/pa/paseo-hub/package.nix
@@ -0,0 +1,42 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  nodejs_22,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "paseo-hub";
+  version = "0.10.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "getpaseo";
+    repo = "hub";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3OToY+Ncm2mS54BN2ZMKz/gLnBgENIG6ig2SSB8a+rE=";
+  };
+
+  # upstream has an invalid dep https://github.com/getpaseo/hub/pull/149
+  postPatch = ''
+    substituteInPlace package-lock.json --replace-fail hubflare cloudflare
+  '';
+
+  nodejs = nodejs_22;
+  npmDepsHash = "sha256-lBePEjJFJ2we9Yx8/KK3lYw6G1S46mIFrBZRAbvWw+c=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Self-hosted automation for Paseo daemons";
+    homepage = "https://github.com/getpaseo/hub";
+    changelog = "https://github.com/getpaseo/hub/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ adamcstephens ];
+    mainProgram = "paseo-hub";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
