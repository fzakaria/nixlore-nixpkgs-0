From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pypilot: init at 0.70
Date: Sat, 27 Jun 2026 11:02:03 +0000
Message-ID: <535993.patch.84b1e986980c@nixpkgs.nixlore.dev>
In-Reply-To: <535993@nixpkgs.nixlore.dev>
References: <535993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535993/commits/84b1e986980c6e034764ce8aea634431e6d3cb3c
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pypilot/package.nix           | 112 ++++++++++++++++++
 .../py/pypilot/pypilot-headless-lcd.patch     |  20 ++++
 .../py/pypilot/pypilot-signalk-access.patch   |  38 ++++++
 pkgs/top-level/python-packages.nix            |   4 +
 4 files changed, 174 insertions(+)
 create mode 100644 pkgs/by-name/py/pypilot/package.nix
 create mode 100644 pkgs/by-name/py/pypilot/pypilot-headless-lcd.patch
 create mode 100644 pkgs/by-name/py/pypilot/pypilot-signalk-access.patch

diff --git a/pkgs/by-name/py/pypilot/package.nix b/pkgs/by-name/py/pypilot/package.nix
new file mode 100644
index 000000000000..7771773cf240
--- /dev/null
+++ b/pkgs/by-name/py/pypilot/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  swig,
+  pkg-config,
+  libgpiod,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "pypilot";
+  version = "0.70";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pypilot";
+    repo = "pypilot";
+    rev = "33a12b06869ba21f854d9d2e1bca12c842421231";
+    hash = "sha256-2EKTHBErpUsm1m7gHcQnQDGMvY22D9+14KEoXqAQO6M=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Keep the control head idle when its LCD is disabled (driver "none"); without
+  # this the screen subprocess busy-loops a core. Use the HTTP status code
+  # (r.status_code) instead of the JSON body's 'statusCode' field in
+  # request_access, and handle HTTP 404 (security disabled on the server) by
+  # skipping token-based auth.
+  patches = [
+    ./pypilot-headless-lcd.patch
+    ./pypilot-signalk-access.patch
+  ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  # swig is the binary tool here (the pyproject build-requirement of the same
+  # name is the PyPI shim for it, dropped in postPatch).
+  nativeBuildInputs = [
+    pkg-config
+    swig
+  ];
+
+  # libgpiod lets setup.py build the HAT display (ugfx) bindings with GPIO.
+  buildInputs = [ libgpiod ];
+
+  # Drop the git+https direct references so the deps resolve to Nix packages.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"RTIMULib @ git+https://github.com/seandepagnier/RTIMULib2@master#subdirectory=Linux/python",' '"RTIMULib",' \
+      --replace-fail '"pypilot_data @ git+https://github.com/pypilot/pypilot_data@1df915910725d586cb846cdca42ee445c2709ff6"' '"pypilot_data"' \
+      --replace-fail 'requires = ["setuptools>=64", "swig"]' 'requires = ["setuptools>=64"]'
+  '';
+
+  # The wheel build runs build_py before build_ext, so SWIG's generated .py
+  # wrappers would be missing from the package. Generate the extensions (and
+  # their wrappers) in-place first so build_py picks them up.
+  preBuild = ''
+    python setup.py build_ext --inplace
+  '';
+
+  dependencies = with python3Packages; [
+    pyserial
+    numpy
+    scipy
+    rtimulib2
+    pypilot-data
+    ujson
+    pyudev
+    inotify
+    zeroconf
+    requests
+    websocket-client
+    flask
+    gevent-websocket
+    python-socketio
+    flask-socketio
+    flask-babel
+    libgpiod
+    pillow
+    wxpython
+    pyopengl
+    pyglet
+    pywavefront
+    importlib-metadata
+  ];
+
+  # Pi 4 GPU (V3D) exposes only desktop GL 3.1; pyglet (pypilot_calibration /
+  # pypilot_scope 3D views) needs >= 3.3 and dies with "Could not create GL
+  # context". Force the llvmpipe software renderer (GL 4.5). No-op for the
+  # non-GL tools (daemon, web, hat).
+  makeWrapperArgs = [
+    "--set"
+    "LIBGL_ALWAYS_SOFTWARE"
+    "1"
+  ];
+
+  # Smoke-test that the SWIG extensions load.
+  pythonImportsCheck = [
+    "pypilot.linebuffer"
+    "pypilot.arduino_servo.arduino_servo"
+  ];
+
+  meta = {
+    description = "Free autopilot for sailboats, supporting SignalK and NMEA";
+    homepage = "http://pypilot.org/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.darkone ];
+    mainProgram = "pypilot";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/py/pypilot/pypilot-headless-lcd.patch b/pkgs/by-name/py/pypilot/pypilot-headless-lcd.patch
new file mode 100644
index 000000000000..7a3867134b54
--- /dev/null
+++ b/pkgs/by-name/py/pypilot/pypilot-headless-lcd.patch
@@ -0,0 +1,20 @@
+Idle the control head's LCD subprocess when no screen is driven.
+
+With the HAT's SPI display disabled (pypilot_hat started with driver "none",
+because the generic SD image has no working device-tree for SPI — see
+doc/probleme-hat-lcd.md), lcd.poll() returns immediately and the subprocess
+busy-loops a CPU core forever. Sleep when there is no screen so the control
+head stays light while keypad/IR/RF keep working.
+
+--- a/hat/hat.py
++++ b/hat/hat.py
+@@ -316,6 +316,9 @@
+                 glutMainLoop()
+             else:
+                 while True:
+                     self.lcd.poll()
++                    if self.lcd.screen is None:
++                        # headless: no LCD to drive, idle (avoid busy-loop)
++                        time.sleep(1)
+
+         super().create(process)
diff --git a/pkgs/by-name/py/pypilot/pypilot-signalk-access.patch b/pkgs/by-name/py/pypilot/pypilot-signalk-access.patch
new file mode 100644
index 000000000000..eded5df2522c
--- /dev/null
+++ b/pkgs/by-name/py/pypilot/pypilot-signalk-access.patch
@@ -0,0 +1,38 @@
+Use r.status_code instead of contents['statusCode'] for HTTP status of
+the SignalK access request response. The JSON body does not always
+carry a 'statusCode' field (notably on 404 when security is disabled),
+so reading it from there raises a KeyError.
+
+Also handle HTTP 404: when signalk-server returns 404 on
+POST /signalk/v1/access/requests, it means server security is not
+enabled and no access token is needed. In that case skip further
+access requests and connect to the WebSocket stream without
+authentication.
+
+--- a/pypilot/signalk.py
++++ b/pypilot/signalk.py
+@@ -420,9 +420,12 @@
+ 
+             contents = pyjson.loads(r.content)
+             print('signalk post', contents)
+-            if contents['statusCode'] == 202 or contents['statusCode'] == 400:
++            if r.status_code == 202 or r.status_code == 400:
+                 self.signalk_access_url = base + contents['href']
+                 print('signalk ' + _('request access url'), self.signalk_access_url)
++            elif r.status_code == 404:
++                print('signalk ' + _('security not enabled, connecting without token'))
++                self.token = 'none'
+         except Exception as e:
+             print('signalk ' + _('error posting access'), e)
+             import traceback
+@@ -454,7 +457,9 @@
+         self.signalk_values = {}
+         self.keep_token = False
+         try:
+-            connect_kwargs = {'header': {'Authorization': 'JWT ' + self.token}}
++            connect_kwargs = {}
++            if self.token and self.token != 'none':
++                connect_kwargs['header'] = {'Authorization': 'JWT ' + self.token}
+             # For a wss:// stream with verification disabled, tell
+             # websocket-client to skip certificate checks (self-signed
+             # certs). It also clears check_hostname when cert_reqs is
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03d1906efcd4..6f7896477af3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15075,6 +15075,8 @@ self: super: with self; {
 
   pypillowfight = callPackage ../development/python-modules/pypillowfight { };
 
+  pypilot-data = callPackage ../development/python-modules/pypilot-data { };
+
   pypinyin = callPackage ../development/python-modules/pypinyin { };
 
   pypiserver = callPackage ../development/python-modules/pypiserver { };
@@ -17624,6 +17626,8 @@ self: super: with self; {
 
   rtfunicode = callPackage ../development/python-modules/rtfunicode { };
 
+  rtimulib2 = callPackage ../development/python-modules/rtimulib2 { };
+
   rtmapi = callPackage ../development/python-modules/rtmapi { };
 
   rtmidi-python = callPackage ../development/python-modules/rtmidi-python { };
