From: "Sayuri Nekomiya" <contactme@awsl.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] responder: fix uncaptured SMB events and certificate generation due to runtime writes to Nix store
Date: Sun, 20 Sep 2026 05:19:33 +0000
Message-ID: <565135.patch.de526cd8d312@nixpkgs.nixlore.dev>
In-Reply-To: <565135@nixpkgs.nixlore.dev>
References: <565135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565135/commits/de526cd8d312134aa55352e4a67be7d5c555cb10
X-GitHub-Login: YuriNek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Responder writes captured SMB hashes beneath its source directory, which is read-only in the Nix store. The resulting exception is silently ignored by the SMB handler, causing authentication attempts to fail silently.

Upstream also generates self-signed TLS certificates on first initialization. The packaged source contains only the generation script, but that script attempts to write its key and certificate into the Nix store, which is read-only, making HTTPS, RDP, QUIC, and other TLS listeners fails to start as they cannot get their certificates.

Set RESPONDER_STATE_DIR to /tmp/Responder by default and route the database, logs, captured credentials, and generated certificates through it.

Add OpenSSL to the runtime environment and patch the upstream certificate script to accept the writable destination.

The wrapper only sets the state location and restrictive umask. Responder creates the required directories lazily during normal initialization.

Add RESPONDER_STATE_DIR environment variable as an override.

Assisted-by: OpenCode (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/re/responder/package.nix         | 33 ++++++--
 .../re/responder/state-directory.patch        | 79 +++++++++++++++++++
 2 files changed, 104 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/re/responder/state-directory.patch

diff --git a/pkgs/by-name/re/responder/package.nix b/pkgs/by-name/re/responder/package.nix
index 66e68a58fd00..7a86639efd98 100644
--- a/pkgs/by-name/re/responder/package.nix
+++ b/pkgs/by-name/re/responder/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   makeWrapper,
+  openssl,
   python3,
 }:
 
@@ -17,6 +18,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-vzn+7w7RgAsCt1pOz53cvBE1F1U+NFE4c1MehwLoFeQ=";
   };
 
+  patches = [ ./state-directory.patch ];
+
+  postPatch = ''
+    patchShebangs certs/gen-self-signed-cert.sh
+  '';
+
   nativeBuildInputs = [
     makeWrapper
   ];
@@ -34,21 +41,31 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
     makeWrapper ${python3.interpreter} $out/bin/responder \
       --set PYTHONPATH "$PYTHONPATH:$out/bin/Responder.py" \
+      --prefix PATH : ${lib.makeBinPath [ openssl ]} \
       --add-flags "$out/share/Responder/Responder.py" \
-      --run "mkdir -p /tmp/Responder"
-
-    substituteInPlace $out/share/Responder/Responder.conf \
-      --replace-fail "Responder-Session.log" "/tmp/Responder/Responder-Session.log" \
-      --replace-fail "Poisoners-Session.log" "/tmp/Responder/Poisoners-Session.log" \
-      --replace-fail "Analyzer-Session.log" "/tmp/Responder/Analyzer-Session" \
-      --replace-fail "Config-Responder.log" "/tmp/Responder/Config-Responder.log" \
-      --replace-fail "Responder.db" "/tmp/Responder/Responder.db"
+      --run ${lib.escapeShellArg ''
+        export RESPONDER_STATE_DIR="''${RESPONDER_STATE_DIR:-/tmp/Responder}"
+        umask 077
+      ''}
 
     runHook postInstall
   '';
 
   meta = {
     description = "LLMNR, NBT-NS and MDNS poisoner, with built-in HTTP/SMB/MSSQL/FTP/LDAP rogue authentication server";
+    longDescription = ''
+      Responder is an LLMNR, NBT-NS and MDNS poisoner with built-in rogue
+      authentication servers for several protocols.
+
+      The Nixpkgs package stores its runtime database, logs, captured
+      credentials, and generated TLS certificates in /tmp/Responder by
+      default. Set RESPONDER_STATE_DIR to use a different location, for
+      example:
+
+        sudo env RESPONDER_STATE_DIR=/var/lib/responder responder -I eth0 -v
+
+      Runtime directories are created during normal initialization.
+    '';
     homepage = "https://github.com/lgandx/Responder";
     changelog = "https://github.com/lgandx/Responder/blob/master/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/by-name/re/responder/state-directory.patch b/pkgs/by-name/re/responder/state-directory.patch
new file mode 100644
index 000000000000..ff9c02843c5a
--- /dev/null
+++ b/pkgs/by-name/re/responder/state-directory.patch
@@ -0,0 +1,79 @@
+diff --git a/certs/gen-self-signed-cert.sh b/certs/gen-self-signed-cert.sh
+index aeb53a7..ecadd2b 100755
+--- a/certs/gen-self-signed-cert.sh
++++ b/certs/gen-self-signed-cert.sh
+@@ -1,3 +1,5 @@
+ #!/bin/bash
+-openssl genrsa -out certs/responder.key 2048
+-openssl req -new -x509 -days 3650 -key certs/responder.key -out certs/responder.crt -subj "/"
++set -eu
++
++openssl genrsa -out "$1/responder.key" 2048
++openssl req -new -x509 -days 3650 -key "$1/responder.key" -out "$1/responder.crt" -subj "/"
+diff --git a/settings.py b/settings.py
+index c48310e..af78563 100755
+--- a/settings.py
++++ b/settings.py
+@@ -29,6 +29,7 @@ class Settings:
+ 	
+ 	def __init__(self):
+ 		self.ResponderPATH = os.path.dirname(__file__)
++		self.StateDir = os.environ.get('RESPONDER_STATE_DIR', self.ResponderPATH)
+ 		self.Bind_To = '0.0.0.0'
+ 
+ 	def __str__(self):
+@@ -142,13 +143,12 @@ class Settings:
+ 		self.SNMP_On_Off     = self.toBool(config.get('Responder Core', 'SNMP'))
+ 
+ 		# Db File
+-		self.DatabaseFile    = os.path.join(self.ResponderPATH, config.get('Responder Core', 'Database'))
++		self.DatabaseFile    = os.path.join(self.StateDir, config.get('Responder Core', 'Database'))
+ 
+ 		# Log Files
+-		self.LogDir = os.path.join(self.ResponderPATH, 'logs')
++		self.LogDir = os.path.join(self.StateDir, 'logs')
+ 
+-		if not os.path.exists(self.LogDir):
+-			os.mkdir(self.LogDir)
++		os.makedirs(self.LogDir, mode=0o700, exist_ok=True)
+ 
+ 		self.SessionLogFile      = os.path.join(self.LogDir, config.get('Responder Core', 'SessionLog'))
+ 		self.PoisonersLogFile    = os.path.join(self.LogDir, config.get('Responder Core', 'PoisonersLog'))
+@@ -308,4 +308,4 @@ class Settings:
+ 		# SSL Options
+-		self.SSLKey  = config.get('HTTPS Server', 'SSLKey')
+-		self.SSLCert = config.get('HTTPS Server', 'SSLCert')
++		self.SSLKey  = os.path.join(self.StateDir, config.get('HTTPS Server', 'SSLKey'))
++		self.SSLCert = os.path.join(self.StateDir, config.get('HTTPS Server', 'SSLCert'))
+ 
+@@ -370,12 +370,15 @@ class Settings:
+ 		self.AnalyzeLogger = logging.getLogger('Analyze Log')
+ 		self.AnalyzeLogger.addHandler(ALog_Handler)
+ 		
+-		# First time Responder run?
+-		if os.path.isfile(self.ResponderPATH+'/Responder.db'):
+-			pass
+-		else:
+-			#If it's the first time, generate SSL certs for this Responder session and send openssl output to /dev/null
+-			Certs = os.system(self.ResponderPATH+"/certs/gen-self-signed-cert.sh >/dev/null 2>&1")
++		# Generate persistent SSL certificates on the first run.
++		if not os.path.isfile(self.SSLCert) or not os.path.isfile(self.SSLKey):
++			os.makedirs(os.path.dirname(self.SSLCert), mode=0o700, exist_ok=True)
++			subprocess.run(
++				[os.path.join(self.ResponderPATH, 'certs/gen-self-signed-cert.sh'), os.path.dirname(self.SSLCert)],
++				check=True,
++				stdout=subprocess.DEVNULL,
++				stderr=subprocess.DEVNULL,
++			)
+ 		
+ 		try:
+ 			NetworkCard = subprocess.check_output(["ifconfig", "-a"])
+diff --git a/utils.py b/utils.py
+index eec962f..5ab8633 100644
+--- a/utils.py
++++ b/utils.py
+@@ -440,3 +440,3 @@ def SaveToDb(result):
+ 		(count,) = res.fetchone()
+-		logfile = os.path.join(settings.Config.ResponderPATH, 'logs', fname)
++		logfile = os.path.join(settings.Config.LogDir, fname)
+ 
