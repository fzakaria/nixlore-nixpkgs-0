From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] home-assistant: python314 compat for update-component-packages
Date: Tue, 22 Jul 2025 20:20:32 +0000
Message-ID: <427555.patch.bc948277878a@nixpkgs.nixlore.dev>
In-Reply-To: <427555@nixpkgs.nixlore.dev>
References: <427555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427555/commits/bc948277878a6257b8061e85f777dfc4a6b9f8f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs/servers/home-assistant/update-component-packages.py:100: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
  tarfile.open(fileobj=BytesIO(response.read())).extractall(tmp)
---
 pkgs/servers/home-assistant/update-component-packages.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index c7ff548bd427..a30117184c9e 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -97,7 +97,7 @@ def parse_components(version: str = "master"):
         with urlopen(
             f"https://github.com/home-assistant/home-assistant/archive/{version}.tar.gz"
         ) as response:
-            tarfile.open(fileobj=BytesIO(response.read())).extractall(tmp)
+            tarfile.open(fileobj=BytesIO(response.read())).extractall(tmp, filter="data")
         # Use part of a script from the Home Assistant codebase
         core_path = os.path.join(tmp, f"core-{version}")
 
