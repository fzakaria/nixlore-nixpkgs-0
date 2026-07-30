From: "Deep Mehta" <mehtag118@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iravoice: init at 0.7.2
Date: Thu, 30 Jul 2026 01:12:23 +0000
Message-ID: <547269.patch.fcd92ae357cb@nixpkgs.nixlore.dev>
In-Reply-To: <547269@nixpkgs.nixlore.dev>
References: <547269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547269/commits/fcd92ae357cbecd4be6b99230ac079e12d4f8713
X-GitHub-Login: deepmehta11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the signed Apple-silicon app installable through Nixpkgs while preserving its upstream notarized DMG and restrictive redistribution terms.

Constraint: The package is unfree and aarch64-darwin only; the derivation output must not be treated as redistributable.

Rejected: Mark unfreeRedistributable | IraVoice permits mirroring the original DMG but not redistribution of a repackaged derivation output

Confidence: high

Scope-risk: narrow

Directive: Preserve the upstream DMG and application signature; do not apply binary patches or fixups.

Tested: nixfmt-rfc-style; maintainer schema; aarch64-darwin evaluation; Nix source prefetch; copied app codesign and Gatekeeper verification.

Not-tested: Full Nix build requires an aarch64-darwin builder.
---
 maintainers/maintainer-list.nix      |  6 ++++
 pkgs/by-name/ir/iravoice/package.nix | 45 ++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ir/iravoice/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d58b413717d4..c876ac07f904 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12050,6 +12050,12 @@
     githubId = 31273774;
     name = "Inigo Querejeta-Azurmendi";
   };
+  iravoiceFounder = {
+    email = "hello@iravoice.com";
+    github = "deepmehta11";
+    githubId = 83613089;
+    name = "IraVoice Founder";
+  };
   irenes = {
     name = "Irene Knapp";
     email = "ireneista@gmail.com";
diff --git a/pkgs/by-name/ir/iravoice/package.nix b/pkgs/by-name/ir/iravoice/package.nix
new file mode 100644
index 000000000000..265eb25122c4
--- /dev/null
+++ b/pkgs/by-name/ir/iravoice/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "iravoice";
+  version = "0.7.2";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://iravoice.com/downloads/IraVoice-${finalAttrs.version}.dmg";
+    hash = "sha256-ZOT+T6mix1NgUwbe8O9uts0bbRL1MMk77MGvPcKSNN0=";
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R IraVoice.app "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Private on-device dictation app for Apple-silicon Macs";
+    homepage = "https://iravoice.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ iravoiceFounder ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
