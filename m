From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] docker-desktop: init at 4.46.0
Date: Wed, 24 Sep 2025 17:10:45 +0000
Message-ID: <445839.patch.2512828c3eba@nixpkgs.nixlore.dev>
In-Reply-To: <445839@nixpkgs.nixlore.dev>
References: <445839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445839/commits/2512828c3eba825bf5cf7ebf57304a154e97dbb2
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-desktop/package.nix | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-desktop/package.nix

diff --git a/pkgs/by-name/do/docker-desktop/package.nix b/pkgs/by-name/do/docker-desktop/package.nix
new file mode 100644
index 000000000000..6bf834fa5091
--- /dev/null
+++ b/pkgs/by-name/do/docker-desktop/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  autoWrapElectronHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "docker-desktop";
+  version = "4.46.0";
+  buildNumber = "204649";
+
+  src = fetchurl (
+    {
+      # https://desktop.docker.com/linux/main/amd64/appcast.xml
+      x86_64-linux = {
+        url = "https://desktop.docker.com/linux/main/amd64/${finalAttrs.buildNumber}/docker-desktop-amd64.deb";
+        hash = "sha256-C3OSnN+SuF5hTCFBQY+M3mwZv1bL1GXrbqWiYmxoPNE=";
+      };
+    }
+    .${stdenvNoCC.hostPlatform.system}
+  );
+
+  postPatch = ''
+    substituteInPlace "usr/lib/systemd/user/docker-desktop.service" \
+      --replace-fail "/opt/docker-desktop/bin/com.docker.backend" "$out/lib/docker-desktop/bin/com.docker.backend"
+
+    rm opt/docker-desktop/*.so*
+  '';
+
+  strictDeps = true;
+  nativeBuildInputs = [ autoWrapElectronHook ] ++
+    lib.optionals stdenvNoCC.hostPlatform.isLinux [
+      # autoPatchelfHook
+      dpkg
+    ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib"
+
+    mv usr/share "$out/share"
+
+    mv opt/docker-desktop "$out/lib/docker-desktop"
+    mv usr/lib/docker "$out/lib/docker"
+    mv usr/lib/systemd "$out/lib/systemd"
+
+    mkdir -p "$out/bin"
+    ln -s "$out/lib/docker-desktop/bin/docker-desktop" "$out/bin/docker-desktop"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "a straightforward Graphical User Interface that lets you manage your containers, applications, and images";
+    license = {
+      fullName = "Docker Subscription Service Agreement";
+      url = "https://www.docker.com/legal/docker-subscription-service-agreement/";
+      free = true;
+    };
+    mainProgram = "docker-desktop";
+    maintainers = [ lib.maintainers.RossSmyth ];
+    platforms = lib.platforms.linux;
+  };
+})
