From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] home-assistant: 2026.9.4 -> 2026.10.0
Date: Wed, 07 Oct 2026 16:30:28 +0000
Message-ID: <571402.patch.a9c12b2ce26d@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/a9c12b2ce26d132121a089e3dfcde3cd742abb4e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/portainer-fixture-autouse.patch         | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/patches/portainer-fixture-autouse.patch

diff --git a/pkgs/servers/home-assistant/patches/portainer-fixture-autouse.patch b/pkgs/servers/home-assistant/patches/portainer-fixture-autouse.patch
deleted file mode 100644
index 05ab53871194..000000000000
--- a/pkgs/servers/home-assistant/patches/portainer-fixture-autouse.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/tests/components/portainer/conftest.py b/tests/components/portainer/conftest.py
-index 83840884f64..e87cae0e210 100644
---- a/tests/components/portainer/conftest.py
-+++ b/tests/components/portainer/conftest.py
-@@ -139,7 +139,7 @@ def mock_portainer_client(mock_portainer_watcher: MagicMock) -> Generator[AsyncM
-         yield client
- 
- 
--@pytest.fixture
-+@pytest.fixture(autouse=True)
- def mock_portainer_event_listeners() -> Generator[dict[int, MagicMock]]:
-     """Mock PortainerEventListener; one MagicMock instance per endpoint_id."""
-     instances: dict[int, MagicMock] = {}
