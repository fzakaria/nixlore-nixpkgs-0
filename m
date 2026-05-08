From: "David Soria Parra" <14013+dsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunk: init at 0.10.0
Date: Fri, 08 May 2026 08:18:40 +0000
Message-ID: <517976.patch.165e3674275a@nixpkgs.nixlore.dev>
In-Reply-To: <517976@nixpkgs.nixlore.dev>
References: <517976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517976/commits/165e3674275a13a9a89817f8d1e06e7bf4497835
X-GitHub-Login: dsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  6 +++
 pkgs/by-name/hu/hunk/package.nix | 80 ++++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/hu/hunk/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 85a354481d6d..8945eac95151 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7347,6 +7347,12 @@
     github = "dsluijk";
     githubId = 8537327;
   };
+  dsp = {
+    email = "nixos@experimentalworks.net";
+    github = "dsp";
+    githubId = 14013;
+    name = "David Soria Parra";
+  };
   dstathis = {
     email = "dylan.stephano-shachter@canonical.com";
     github = "dstathis";
diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
new file mode 100644
index 000000000000..1c0026341bcb
--- /dev/null
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  autoPatchelfHook,
+}:
+
+let
+  version = "0.10.0";
+
+  source = fetchFromGitHub {
+    owner = "modem-dev";
+    repo = "hunk";
+    tag = "v${version}";
+    hash = "sha256-S2EuZW5vzyk3FGhUQbyanE3hdlnb9F6GQMtu2k8pjrM=";
+  };
+
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://registry.npmjs.org/hunkdiff-linux-x64/-/hunkdiff-linux-x64-${version}.tgz";
+      hash = "sha256-ICkeeCq8X7czMDtVBH3P5lPDhSrgueZMeQb0QwTcfSA=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://registry.npmjs.org/hunkdiff-linux-arm64/-/hunkdiff-linux-arm64-${version}.tgz";
+      hash = "sha256-+1/uVxcmkyqYSTDz9gk+aZOgTKUzcypgichFfMwnGF4=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hunk";
+  inherit version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D bin/hunk -t $out/bin
+    install -D LICENSE -t $out/share/licenses/hunk
+    install -D ${source}/skills/hunk-review/SKILL.md -t $out/bin/skills/hunk-review
+
+    runHook postInstall
+  '';
+
+  dontBuild = true;
+  dontStrip = true;
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/hunk --version
+    $out/bin/hunk skill path
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Review-first terminal diff viewer for agent-authored changesets";
+    homepage = "https://github.com/modem-dev/hunk";
+    changelog = "https://github.com/modem-dev/hunk/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "hunk";
+    maintainers = with lib.maintainers; [ dsp ];
+    platforms = lib.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
