From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashmarks: init at 0-unstable-2026-10-06
Date: Thu, 26 Nov 2026 15:06:22 +0000
Message-ID: <593678.patch.14065f948755@nixpkgs.nixlore.dev>
In-Reply-To: <593678@nixpkgs.nixlore.dev>
References: <593678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593678/commits/14065f948755be850f6cdf3baca8d07eb53d36ef
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashmarks/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ba/bashmarks/package.nix

diff --git a/pkgs/by-name/ba/bashmarks/package.nix b/pkgs/by-name/ba/bashmarks/package.nix
new file mode 100644
index 000000000000..a714614d66c4
--- /dev/null
+++ b/pkgs/by-name/ba/bashmarks/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bashmarks";
+  version = "0-unstable-2026-10-06";
+
+  src = fetchFromGitHub {
+    owner = "huyng";
+    repo = "bashmarks";
+    rev = "f051b9ded1f4869dd72fc7763d428efc06b290ea";
+    hash = "sha256-uECAo/RRcRO5dosIoQn9Tvh5C1uA67IIY+iAXiaw34Q=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Pure shell scrip
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # Upstream's `make install` just copies the script
+    # into ~/.local/bin.
+
+    # The file is meant to be sourced, not executed, so
+    # it goes into share/.
+
+    install -Dm644 bashmarks.sh $out/share/bashmarks/bashmarks.sh
+
+    runHook postInstall
+  '';
+
+  # Small check to make sure script parse under bash.
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    bash -n $out/share/bashmarks/bashmarks.sh
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Directory bookmarks for the shell";
+    homepage = "https://github.com/huyng/bashmarks";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
