From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] toothspin: fix aiosendspin 11.0.0 compatibility
Date: Thu, 03 Dec 2026 01:20:43 +0000
Message-ID: <596876.patch.21e09d65fc63@nixpkgs.nixlore.dev>
In-Reply-To: <596876@nixpkgs.nixlore.dev>
References: <596876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596876/commits/21e09d65fc633ec2f459d618460e8a3f2aa6b068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6544ae03f8cdccf7e1aaee5edbc24152138c4be)
---
 .../by-name/to/toothspin/aiosendspin-11.patch | 35 +++++++++++++++++++
 pkgs/by-name/to/toothspin/package.nix         |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/to/toothspin/aiosendspin-11.patch

diff --git a/pkgs/by-name/to/toothspin/aiosendspin-11.patch b/pkgs/by-name/to/toothspin/aiosendspin-11.patch
new file mode 100644
index 000000000000..4e92fc9ccd38
--- /dev/null
+++ b/pkgs/by-name/to/toothspin/aiosendspin-11.patch
@@ -0,0 +1,35 @@
+diff --git a/src/toothspin/source.py b/src/toothspin/source.py
+--- a/src/toothspin/source.py
++++ b/src/toothspin/source.py
+@@ -17,4 +17,3 @@
+ from aiosendspin.models.core import DeviceInfo
+ from aiosendspin.models.player import SupportedAudioFormat
+-from aiosendspin.models.source import ClientHelloSourceFeatures, ClientHelloSourceSupport
+ from aiosendspin.models.types import AudioCodec, GoodbyeReason, Roles, SignalState
+@@ -131,7 +130,4 @@
+             )
+             if self._pin_pairing
+             else None,
+-            source_support=ClientHelloSourceSupport(
+-                features=ClientHelloSourceFeatures(line_sense=True)
+-            ),
+         )
+diff --git a/tests/test_source_integration.py b/tests/test_source_integration.py
+--- a/tests/test_source_integration.py
++++ b/tests/test_source_integration.py
+@@ -11,6 +11,6 @@
+ from aiosendspin.models.types import SignalState
+ from aiosendspin.noise.keys import Identity, generate_psk, psk_id_for
+-from aiosendspin.noise.trust_store import InMemoryServerPairingStore, PairingPsk
++from aiosendspin.noise.trust_store import InMemoryServerPairingStore, PairingPsk, StagedPairingPsk
+ from aiosendspin.server.roles.source.events import (
+     SourceSignalChangedEvent,
+     SourceStreamStartedEvent,
+@@ -65,3 +65,6 @@
+     pairing = PairingPsk(psk_id=psk_id_for(psk), psk=psk)
+     await source._store.set_pairing_psk(pairing)  # noqa: SLF001
+-    await server_store.stage_pairing_psk(source.client.identity.peer_id, pairing)
++    await server_store.stage_pairing_psk(
++        source.client.identity.peer_id,
++        StagedPairingPsk(psk_id=pairing.psk_id, psk=pairing.psk),
++    )
diff --git a/pkgs/by-name/to/toothspin/package.nix b/pkgs/by-name/to/toothspin/package.nix
index 5d8c869c8eb3..89d9f9a4bd49 100644
--- a/pkgs/by-name/to/toothspin/package.nix
+++ b/pkgs/by-name/to/toothspin/package.nix
@@ -18,6 +18,8 @@ python3Packages.buildPythonApplication rec {
 
   pythonRelaxDeps = [ "aiosendspin" ];
 
+  patches = [ ./aiosendspin-11.patch ];
+
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
