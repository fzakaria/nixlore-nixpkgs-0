From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] home-assistant: fix portainer test hang
Date: Sun, 27 Sep 2026 16:36:44 +0000
Message-ID: <567554.patch.51a0e0036e42@nixpkgs.nixlore.dev>
In-Reply-To: <567554@nixpkgs.nixlore.dev>
References: <567554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567554/commits/51a0e0036e424cddf86143c5f34f7d699b2f5bd8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix             |  3 +++
 .../patches/portainer-fixture-autouse.patch         | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/patches/portainer-fixture-autouse.patch

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index f033aaee8b8a..a075201e6b16 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -306,6 +306,9 @@ python3Packages.buildPythonApplication rec {
     # No scaring our users about our install method
     ./patches/nixos-was-never-supported.patch
 
+    # Fix portainer hang due to missing fixture autouse
+    ./patches/portainer-fixture-autouse.patch
+
     # Patch path to ffmpeg binary
     (replaceVars ./patches/ffmpeg-path.patch {
       ffmpeg = "${lib.getExe ffmpeg-headless}";
diff --git a/pkgs/servers/home-assistant/patches/portainer-fixture-autouse.patch b/pkgs/servers/home-assistant/patches/portainer-fixture-autouse.patch
new file mode 100644
index 000000000000..05ab53871194
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/portainer-fixture-autouse.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/components/portainer/conftest.py b/tests/components/portainer/conftest.py
+index 83840884f64..e87cae0e210 100644
+--- a/tests/components/portainer/conftest.py
++++ b/tests/components/portainer/conftest.py
+@@ -139,7 +139,7 @@ def mock_portainer_client(mock_portainer_watcher: MagicMock) -> Generator[AsyncM
+         yield client
+ 
+ 
+-@pytest.fixture
++@pytest.fixture(autouse=True)
+ def mock_portainer_event_listeners() -> Generator[dict[int, MagicMock]]:
+     """Mock PortainerEventListener; one MagicMock instance per endpoint_id."""
+     instances: dict[int, MagicMock] = {}
