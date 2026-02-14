From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.7.6 -> 2.7.8
Date: Sat, 14 Feb 2026 18:40:34 +0000
Message-ID: <490466.patch.3426c75e672a@nixpkgs.nixlore.dev>
In-Reply-To: <490466@nixpkgs.nixlore.dev>
References: <490466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490466/commits/3426c75e672a7699103126f711ca6f4e82b275c0
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/music-assistant/server/releases/tag/2.7.7

https://github.com/music-assistant/server/releases/tag/2.7.8

diff: https://github.com/music-assistant/server/compare/2.7.6...2.7.8
---
 .../music-assistant/fix-webserver-tests-in-sandbox.patch  | 8 ++++----
 pkgs/by-name/mu/music-assistant/frontend.nix              | 4 ++--
 pkgs/by-name/mu/music-assistant/package.nix               | 5 +++--
 pkgs/by-name/mu/music-assistant/providers.nix             | 2 +-
 4 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch b/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
index b930b57f8010..69b6a0f3f52b 100644
--- a/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
+++ b/pkgs/by-name/mu/music-assistant/fix-webserver-tests-in-sandbox.patch
@@ -1,11 +1,11 @@
 diff --git a/music_assistant/helpers/util.py b/music_assistant/helpers/util.py
-index bc14912b..d207b855 100644
+index 377c7221..aaf6460d 100644
 --- a/music_assistant/helpers/util.py
 +++ b/music_assistant/helpers/util.py
-@@ -274,7 +274,7 @@ async def get_ip_addresses(include_ipv6: bool = False) -> tuple[str, ...]:
-                 if ip.is_IPv6 and not include_ipv6:
+@@ -305,7 +305,7 @@ async def get_ip_addresses(include_ipv6: bool = False) -> tuple[str, ...]:
                      continue
-                 ip_str = str(ip.ip)
+                 # ifaddr returns IPv6 addresses as (address, flowinfo, scope_id) tuples
+                 ip_str = ip.ip[0] if isinstance(ip.ip, tuple) else ip.ip
 -                if ip_str.startswith(("127", "169.254")):
 +                if ip_str.startswith(("127", "169.254")) and "PYTEST_VERSION" not in os.environ:
                      # filter out IPv4 loopback/APIPA address
diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
index 5108683f8198..b401e501ccc1 100644
--- a/pkgs/by-name/mu/music-assistant/frontend.nix
+++ b/pkgs/by-name/mu/music-assistant/frontend.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "music-assistant-frontend";
-  version = "2.17.76";
+  version = "2.17.73";
   pyproject = true;
 
   src = fetchPypi {
     pname = "music_assistant_frontend";
     inherit version;
-    hash = "sha256-wQ+6xD1BDajMIpz7VVH0j/AIgCcIVjv1Y/k/kMYv96U=";
+    hash = "sha256-vmZa98pT5Cg22fa73/KTrMUqP4Axc1y4x710HCxBzIY=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 26783526f7eb..9b0e4ecdce32 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -47,14 +47,14 @@ assert
 
 python.pkgs.buildPythonApplication rec {
   pname = "music-assistant";
-  version = "2.7.6";
+  version = "2.7.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = version;
-    hash = "sha256-tAzCEU8jFWENOy0WaAchuhQGjmQl8BTW9TuGZPJByPw=";
+    hash = "sha256-o17H8cmMC8szh/hfgdq0JWCPh45TkrhuXOikr+DcBw8=";
   };
 
   patches = [
@@ -186,6 +186,7 @@ python.pkgs.buildPythonApplication rec {
     "tests/core/test_server_base.py::test_events"
     # provider is missing dependencies
     "tests/providers/nicovideo"
+    "tests/providers/apple_music"
   ];
 
   pythonImportsCheck = [ "music_assistant" ];
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index b60bff14bdf3..acf13b443f90 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.7.6";
+  version = "2.7.8";
   providers = {
     airplay =
       ps: with ps; [
