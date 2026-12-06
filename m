From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-channelstatus: init at 1.1.1
Date: Sun, 06 Dec 2026 20:17:36 +0000
Message-ID: <598443.patch.f3b31bc7282e@nixpkgs.nixlore.dev>
In-Reply-To: <598443@nixpkgs.nixlore.dev>
References: <598443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598443/commits/f3b31bc7282e37a397614a22008c5d272f22331b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-channelstatus/package.nix        | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-channelstatus/package.nix

diff --git a/pkgs/by-name/ni/nixos-channelstatus/package.nix b/pkgs/by-name/ni/nixos-channelstatus/package.nix
new file mode 100644
index 000000000000..2eee1b5eef10
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-channelstatus/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixos-channelstatus";
+  version = "1.1.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "DocBrown101";
+    repo = "org.kde.plasma.nixos.channelstatus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sTZW9M76+NXcChIDFRygvmWz9El+A6+sIYpqRYOCB50=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    widgetDir="$out/share/plasma/plasmoids/org.kde.plasma.nixos.channelstatus"
+    mkdir -p "$widgetDir"
+    cp -r . "$widgetDir/"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plasma/Applet for KDE to show the status of NixOS channels";
+    homepage = "https://github.com/DocBrown101/org.kde.plasma.nixos.channelstatus";
+    changelog = "https://github.com/DocBrown101/org.kde.plasma.nixos.channelstatus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.all;
+  };
+})
