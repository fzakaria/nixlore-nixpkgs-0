From: "Cal" <acc@calrichards.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elio-bin: init at 1.11.2
Date: Wed, 05 Aug 2026 13:20:53 +0000
Message-ID: <549527.patch.5c91a11e147d@nixpkgs.nixlore.dev>
In-Reply-To: <549527@nixpkgs.nixlore.dev>
References: <549527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549527/commits/5c91a11e147d5829baab03ad419a911d390df4b7
X-GitHub-Login: caliguIa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elio-bin/darwin.nix  | 31 +++++++++++++++
 pkgs/by-name/el/elio-bin/linux.nix   | 57 ++++++++++++++++++++++++++++
 pkgs/by-name/el/elio-bin/package.nix | 39 +++++++++++++++++++
 3 files changed, 127 insertions(+)
 create mode 100644 pkgs/by-name/el/elio-bin/darwin.nix
 create mode 100644 pkgs/by-name/el/elio-bin/linux.nix
 create mode 100644 pkgs/by-name/el/elio-bin/package.nix

diff --git a/pkgs/by-name/el/elio-bin/darwin.nix b/pkgs/by-name/el/elio-bin/darwin.nix
new file mode 100644
index 000000000000..27d24d6944ad
--- /dev/null
+++ b/pkgs/by-name/el/elio-bin/darwin.nix
@@ -0,0 +1,31 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  testers,
+  pname,
+  version,
+  meta,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/elio-fm/elio/releases/download/v${version}/elio-${version}-aarch64-apple-darwin.tar.gz";
+    hash = "sha256-h0wX5ytVYfpmj6dqrANLyareBklenrEBgVZXKbisSow=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 elio -t $out/bin
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = meta // {
+    platforms = [ "aarch64-darwin" ];
+  };
+})
diff --git a/pkgs/by-name/el/elio-bin/linux.nix b/pkgs/by-name/el/elio-bin/linux.nix
new file mode 100644
index 000000000000..5431d3168d75
--- /dev/null
+++ b/pkgs/by-name/el/elio-bin/linux.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  testers,
+  pname,
+  version,
+  meta,
+}:
+let
+  arch =
+    {
+      x86_64-linux = "x86_64-unknown-linux-gnu";
+      aarch64-linux = "aarch64-unknown-linux-gnu";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/elio-fm/elio/releases/download/v${version}/elio-${version}-${arch}.tar.gz";
+    hash =
+      {
+        x86_64-linux = "sha256-9cW/xUA9p0LEYI3/j4MGPVZvcyJpV1JYKYBuHur4sTM=";
+        aarch64-linux = "sha256-zg141Dp+jHwAqzoaCNvOoC7ZFeAX+cO8HZF5W7wz1Qs=";
+      }
+      .${stdenv.hostPlatform.system};
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 elio -t $out/bin
+    install -Dm644 packaging/linux/elio.desktop -t $out/share/applications
+    cp -r packaging/linux/icons $out/share/icons
+
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = meta // {
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/el/elio-bin/package.nix b/pkgs/by-name/el/elio-bin/package.nix
new file mode 100644
index 000000000000..913aceb97119
--- /dev/null
+++ b/pkgs/by-name/el/elio-bin/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+}:
+let
+  pname = "elio-bin";
+  version = "1.11.2";
+
+  meta = {
+    description = "Snappy, batteries-included terminal file manager with rich previews, inline images, bulk actions, and trash support";
+    homepage = "https://github.com/elio-fm/elio";
+    changelog = "https://github.com/elio-fm/elio/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "elio";
+    maintainers = with lib.maintainers; [
+      caliguIa
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      pname
+      version
+      meta
+      ;
+  }
+else if stdenv.hostPlatform.isLinux then
+  callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      meta
+      ;
+  }
+else
+  throw "Unsupported platform: ${stdenv.hostPlatform.system}"
