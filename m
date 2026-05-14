From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasma: init at 1.2.1
Date: Thu, 14 May 2026 13:51:17 +0000
Message-ID: <520105.patch.8fb5ecd1c09b@nixpkgs.nixlore.dev>
In-Reply-To: <520105@nixpkgs.nixlore.dev>
References: <520105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520105/commits/8fb5ecd1c09b94b37b48a91193ed86a6554a4ef4
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasma/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma/package.nix

diff --git a/pkgs/by-name/pl/plasma/package.nix b/pkgs/by-name/pl/plasma/package.nix
new file mode 100644
index 000000000000..c5f06808c147
--- /dev/null
+++ b/pkgs/by-name/pl/plasma/package.nix
@@ -0,0 +1,32 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  juce,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasma";
+  version = "1.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Dimethoxy";
+    repo = "Plasma";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XfHYGZRgZ2fuVIasp4CSnwmO/MW254b6fgFAQmVug2Q=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ juce.projucerHook ];
+
+  jucerFile = "Plasma.jucer";
+
+  meta = {
+    description = "Asymmetrical Distortion Audio Plugin";
+    homepage = "https://github.com/Dimethoxy/Plasma";
+    license = lib.licenses.agpl3Plus;
+    inherit (juce.projucerHook.meta) platforms;
+    maintainers = [ lib.maintainers.bandithedoge ];
+  };
+})
