From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pa-dlna: init at 1.2
Date: Sun, 10 May 2026 23:41:20 +0000
Message-ID: <518883.patch.31ab3ffa7b42@nixpkgs.nixlore.dev>
In-Reply-To: <518883@nixpkgs.nixlore.dev>
References: <518883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518883/commits/31ab3ffa7b42cf0c0b611e55d099dd86d53f9a00
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pa-dlna/package.nix | 69 +++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/pa/pa-dlna/package.nix

diff --git a/pkgs/by-name/pa/pa-dlna/package.nix b/pkgs/by-name/pa/pa-dlna/package.nix
new file mode 100644
index 000000000000..871f73d77572
--- /dev/null
+++ b/pkgs/by-name/pa/pa-dlna/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  curl,
+  fetchFromGitLab,
+  flac,
+  ffmpeg-headless,
+  lame,
+  pulseaudio,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "pa-dlna";
+  version = "1.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "xdegaye";
+    repo = "pa-dlna";
+    tag = finalAttrs.version;
+    hash = "sha256-f0JGJwenKH/4LQv40AhmpYmzAzqkSUhdTBeB4VzqTaQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace pa_dlna/encoders.py \
+      --replace-fail "shutil.which('ffmpeg')" "'${lib.getExe ffmpeg-headless}'" \
+      --replace-fail "shutil.which('flac')" "'${lib.getExe flac}'" \
+      --replace-fail "shutil.which('lame')" "'${lib.getExe lame}'"
+    substituteInPlace pa_dlna/pa_dlna.py \
+      --replace-fail "shutil.which('parec')" "'${lib.getExe' pulseaudio "parec"}'"
+    substituteInPlace systemd/pa-dlna.service \
+      --replace-fail "/usr/bin/pa-dlna" "$out/bin/pa-dlna"
+  '';
+
+  build-system = [ python3.pkgs.flit-core ];
+
+  dependencies = with python3.pkgs; [
+    libpulse
+    psutil
+    systemd-python
+  ];
+
+  postInstall = ''
+    install systemd/pa-dlna.service -Dt $out/share/systemd/user/
+  '';
+
+  nativeCheckInputs = [
+    curl
+    ffmpeg-headless
+    python3.pkgs.pytestCheckHook
+  ];
+
+  disabledTests = [
+    # path to parec is patched and which breaks the mocking
+    "test_no_parec"
+  ];
+
+  pythonImportsCheck = [ "pa_dlna" ];
+
+  meta = {
+    description = "UPnP control point forwarding PulseAudio streams to DLNA devices";
+    homepage = "https://gitlab.com/xdegaye/pa-dlna";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    mainProgram = "pa-dlna";
+  };
+})
