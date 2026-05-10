From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.libpulse: init at 0.7
Date: Sun, 10 May 2026 23:41:19 +0000
Message-ID: <518883.patch.7d169dc52f95@nixpkgs.nixlore.dev>
In-Reply-To: <518883@nixpkgs.nixlore.dev>
References: <518883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518883/commits/7d169dc52f95b5d4ccdd651514c3508af45de041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libpulse/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/libpulse/default.nix

diff --git a/pkgs/development/python-modules/libpulse/default.nix b/pkgs/development/python-modules/libpulse/default.nix
new file mode 100644
index 000000000000..3b07c0116fbc
--- /dev/null
+++ b/pkgs/development/python-modules/libpulse/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  flit-core,
+  glibcLocales,
+  libpulseaudio,
+  pulseaudio,
+  pytestCheckHook,
+  stdenv,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "libpulse";
+  version = "0.7";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "xdegaye";
+    repo = "libpulse";
+    tag = finalAttrs.version;
+    hash = "sha256-JxWJaD/9WxvF/lajWWot10/urqGktr4JGGOJRNhbPjk=";
+  };
+
+  postPatch = ''
+    substituteInPlace libpulse/libpulse_ctypes.py \
+      --replace-fail "find_library('pulse')" "'${lib.getLib libpulseaudio}/lib/libpulse${stdenv.hostPlatform.extensions.sharedLibrary}'"
+  '';
+
+  build-system = [ flit-core ];
+
+  nativeCheckInputs = [
+    glibcLocales
+    pulseaudio
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # using pulseaudio as it is easier to setup than pipewire
+  preCheck = ''
+    mkdir -p $HOME/.config/pulse/
+    cp ${pulseaudio}/etc/pulse/* $HOME/.config/pulse/
+    pulseaudio --verbose --daemonize=yes
+  '';
+
+  disabledTests = [
+    # path to lib is patched and which breaks the mocking
+    "test_missing_lib"
+  ];
+
+  pythonImportsCheck = [ "libpulse" ];
+
+  meta = {
+    description = "Asyncio interface to the Pulseaudio and Pipewire pulse library";
+    homepage = "https://gitlab.com/xdegaye/libpulse";
+    license = lib.licenses.mit;
+    mainProgram = "pactl-py";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87bf5404cb22..c1ff23cf8e4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8855,6 +8855,8 @@ self: super: with self; {
     pkgsLibpcap = pkgs.libpcap; # Needs the C library
   };
 
+  libpulse = callPackage ../development/python-modules/libpulse { };
+
   libpurecool = callPackage ../development/python-modules/libpurecool { };
 
   libpwquality = lib.pipe pkgs.libpwquality [
