From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jack-client: init at 0.5.5
Date: Thu, 18 Jun 2026 21:53:30 +0000
Message-ID: <533115.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
In-Reply-To: <533115@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115/commits/78cde7e5e28fa89be642650c9df966ac8b70d623
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jack-client/default.nix    | 104 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/python-modules/jack-client/default.nix

diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
new file mode 100644
index 000000000000..4017a0a4852d
--- /dev/null
+++ b/pkgs/development/python-modules/jack-client/default.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cffi,
+  numpy,
+  jack2,
+  jack-example-tools,
+  libjack2,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "jack-client";
+  version = "0.5.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spatialaudio";
+    repo = "jackclient-python";
+    tag = finalAttrs.version;
+    hash = "sha256-SqDHFUlAtGbT/UJALykPvdP7+5KUlZkMpwYDjq+rU98=";
+  };
+
+  # jack.py uses cffi to bind to libjack, so cffi is needed at runtime.
+  # It’s also needed while building the wheel.
+  build-system = [
+    setuptools
+    cffi
+  ];
+
+  dependencies = [
+    cffi
+  ];
+
+  optional-dependencies = {
+    numpy = [ numpy ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    jack2 # jackd
+    jack-example-tools # jack_lsp
+  ];
+
+  preCheck = ''
+    export JACK_NO_AUDIO_RESERVATION=1
+    export JACK_PROMISCUOUS_SERVER=1
+    export JACK_DEFAULT_SERVER=nix-build
+
+    cleanup() {
+      if [[ -n "''${jackd_pid:-}" ]]; then
+        kill -- "$jackd_pid" || true
+        wait -- "$jackd_pid" || true
+      fi
+    }
+
+    trap cleanup EXIT
+
+    # Starting a dummy JACK server for the tests
+    jackd --no-realtime -n "$JACK_DEFAULT_SERVER" -d dummy -r 48000 -p 1024 &
+    jackd_pid=$!
+
+    # Wait until JACK server is accepting JACK clients.
+    for i in {0..1000}; do
+      if jack_lsp &>/dev/null; then jackd_started=1; break; fi
+      sleep .1s
+    done
+
+    if [[ ! -v jackd_started ]]; then
+      >&2 echo 'JACK server did not start'
+      exit 1
+    fi
+  '';
+
+  postPatch =
+    let
+      libjack2LibPath = "${lib.getLib libjack2}/lib/libjack${stdenv.hostPlatform.extensions.sharedLibrary}";
+    in
+    ''
+      substituteInPlace src/jack.py \
+        --replace-fail "_find_library('libjack64')" "'${libjack2LibPath}'" \
+        --replace-fail "_find_library('libjack')" "'${libjack2LibPath}'" \
+        --replace-fail "_find_library('jack')" "'${libjack2LibPath}'"
+    '';
+
+  pythonImportsCheck = [
+    "jack"
+  ];
+
+  meta = {
+    description = "JACK Audio Connection Kit client for Python";
+    homepage = "https://jackclient-python.readthedocs.io/";
+    changelog = "https://jackclient-python.readthedocs.io/en/${finalAttrs.version}/version-history.html";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.unclechu ];
+    # Could just use libjack2.meta.platforms here but dummy JACK server for the
+    # tests is failing to start on x86_64-darwin & aarch64-darwin.
+    # jack.JackOpenError: Error initializing "MyGreatClient": <jack.Status 0x11: failure, server_failed>
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3cb3778fdd7..2fd13cb921ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7977,6 +7977,8 @@ self: super: with self; {
 
   j2lint = callPackage ../development/python-modules/j2lint { };
 
+  jack-client = callPackage ../development/python-modules/jack-client { };
+
   jaconv = callPackage ../development/python-modules/jaconv { };
 
   jalali-core = callPackage ../development/python-modules/jalali-core { };
