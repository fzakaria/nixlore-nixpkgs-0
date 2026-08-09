From: "Sameral" <a1169975581@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexus-shell: init at 1.6.9
Date: Sun, 09 Aug 2026 10:23:01 +0000
Message-ID: <550734.patch.874b813bd192@nixpkgs.nixlore.dev>
In-Reply-To: <550734@nixpkgs.nixlore.dev>
References: <550734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550734/commits/874b813bd19234c7fd2986bf831c0a046685d209
X-GitHub-Login: viewer12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.6)
---
 maintainers/maintainer-list.nix         |  6 +++
 pkgs/by-name/ne/nexus-shell/package.nix | 49 +++++++++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ne/nexus-shell/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ea7515f97423..99994138a2e7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29956,6 +29956,12 @@
     githubId = 94648307;
     name = "Thanh Viet Nguyen";
   };
+  viewer12 = {
+    email = "marketing@nexusshell.app";
+    github = "viewer12";
+    githubId = 25808434;
+    name = "Sameral";
+  };
   vifino = {
     email = "vifino@tty.sh";
     github = "vifino";
diff --git a/pkgs/by-name/ne/nexus-shell/package.nix b/pkgs/by-name/ne/nexus-shell/package.nix
new file mode 100644
index 000000000000..097cb242ec81
--- /dev/null
+++ b/pkgs/by-name/ne/nexus-shell/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "nexus-shell";
+  version = "1.6.9";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/viewer12/Nexus-Shell-Releases/releases/download/v${finalAttrs.version}/Nexus-Shell-v${finalAttrs.version}.dmg";
+    hash = "sha256-CIk465AXYKMSO+fI3xikHUgPI0NYo6VvJI3oi8yDph0=";
+  };
+
+  # The image uses APFS. Avoid extracting macOS extended attributes as files,
+  # since that would corrupt the signed application bundle.
+  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";
+
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R "Nexus Shell.app" "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  # Preserve the notarized signatures of the bundled binaries and resources.
+  dontFixup = true;
+
+  meta = {
+    description = "Native macOS SSH workspace for terminal, SFTP, Docker, and server monitoring";
+    homepage = "https://nexusshell.app/";
+    changelog = "https://github.com/viewer12/Nexus-Shell-Releases/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ viewer12 ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
