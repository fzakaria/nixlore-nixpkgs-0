From: "Luke Curley" <432854+kixelated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.playwright: 1.64.1 -> 1.65.0
Date: Tue, 10 Nov 2026 00:07:01 +0000
Message-ID: <585789.patch.336eafacd613@nixpkgs.nixlore.dev>
In-Reply-To: <585789@nixpkgs.nixlore.dev>
References: <585789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585789/commits/336eafacd613bddd62bb8b4694d1c9e484608995
X-GitHub-Login: kixelated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/playwright/default.nix     |  4 ++--
 .../playwright/driver-location.patch          | 20 +++++++++++--------
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index e7c432f7ec88..2ae011bae504 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -31,14 +31,14 @@ in
 buildPythonPackage (finalAttrs: {
   pname = "playwright";
   # run ./pkgs/development/web/playwright/update.sh to update
-  version = "1.64.0";
+  version = "1.65.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "playwright-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BVgk+YS0CMVTmK1MQr3iEl+TQrGJXuhlYp4EG6Wd6PU=";
+    hash = "sha256-dnUsj7ftIjxD5JkDo+h3k9bXI6USnfXKh6a4sTfgSu8=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/playwright/driver-location.patch b/pkgs/development/python-modules/playwright/driver-location.patch
index f32d16186feb..4377a79791bd 100644
--- a/pkgs/development/python-modules/playwright/driver-location.patch
+++ b/pkgs/development/python-modules/playwright/driver-location.patch
@@ -1,20 +1,24 @@
 diff --git a/playwright/_impl/_driver.py b/playwright/_impl/_driver.py
-index 22b53b8..43fdbd5 100644
 --- a/playwright/_impl/_driver.py
 +++ b/playwright/_impl/_driver.py
-@@ -23,14 +23,7 @@ from playwright._repo_version import version
+@@ -23,19 +23,7 @@ from playwright._repo_version import version
  
  
  def compute_driver_executable() -> Tuple[str, str]:
 -    driver_path = Path(inspect.getfile(playwright)).parent / "driver"
 -    cli_path = str(driver_path / "package" / "cli.js")
--    if sys.platform == "win32":
--        return (
--            os.getenv("PLAYWRIGHT_NODEJS_PATH", str(driver_path / "node.exe")),
--            cli_path,
+-    node_path = os.getenv("PLAYWRIGHT_NODEJS_PATH")
+-    if node_path:
+-        return (node_path, cli_path)
+-    bundled_node = driver_path / ("node.exe" if sys.platform == "win32" else "node")
+-    if not bundled_node.is_file():
+-        # The source distribution ships the driver without Node.js.
+-        raise Error(
+-            "This installation of Playwright does not include Node.js. "
+-            "Set PLAYWRIGHT_NODEJS_PATH pointing to Node.js executable."
 -        )
--    return (os.getenv("PLAYWRIGHT_NODEJS_PATH", str(driver_path / "node")), cli_path)
+-    return (str(bundled_node), cli_path)
 +    return "@nodejs@", "@driver@"
  
  
- def get_driver_env() -> dict:
+ def node_launch_error(executable: str, error: OSError) -> Error:
