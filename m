From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zhongdou-sans: init at 3.000
Date: Sat, 17 Oct 2026 09:01:26 +0000
Message-ID: <575190.patch.163a351fc45e@nixpkgs.nixlore.dev>
In-Reply-To: <575190@nixpkgs.nixlore.dev>
References: <575190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575190/commits/163a351fc45e0fa58ab828138c93b99001b7adb0
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/zh/zhongdou-sans/package.nix | 63 +++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/zh/zhongdou-sans/package.nix

diff --git a/pkgs/by-name/zh/zhongdou-sans/package.nix b/pkgs/by-name/zh/zhongdou-sans/package.nix
new file mode 100644
index 000000000000..7ada15b6a93b
--- /dev/null
+++ b/pkgs/by-name/zh/zhongdou-sans/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zhongdou-sans";
+  version = "3.000";
+
+  # New nixpkgs packages use structured derivation attributes for safer builds.
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "otakutyrant";
+    repo = "Zhongdou-Sans";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jZPcmT5mqG6WAVEaq3QOpawMBQjx5M5H/TWBHgXMxc0=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ python3Packages.fonttools ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Apply the project's reproducible transformations to its upstream font.
+    python tools/build_font.py fonts/variable/ZhudouSansVF.ttf ZhongdouSansVF.ttf
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 ZhongdouSansVF.ttf \
+      "$out/share/fonts/truetype/ZhongdouSansVF.ttf"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Reuse the upstream structural checks against the installed font.
+    python tools/check_release.py "v${finalAttrs.version}" \
+      "$out/share/fonts/truetype/ZhongdouSansVF.ttf"
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "CJK punctuation font with centered Simplified Chinese punctuation";
+    homepage = "https://github.com/otakutyrant/Zhongdou-Sans";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.otakutyrant ];
+    platforms = lib.platforms.all;
+  };
+})
