From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.craft-providers: 2.3.1 -> 2.4.0
Date: Tue, 22 Jul 2025 09:52:54 +0000
Message-ID: <427404.patch.7356bc8e1633@nixpkgs.nixlore.dev>
In-Reply-To: <427404@nixpkgs.nixlore.dev>
References: <427404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427404/commits/7356bc8e1633c81d4a8abc20b1b44cc07ab9e1b4
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../craft-providers/default.nix               |  6 +++---
 .../craft-providers/inject-snaps.patch        | 21 ++++++++++++-------
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/craft-providers/default.nix b/pkgs/development/python-modules/craft-providers/default.nix
index 785f5a0dcdcc..1d0969cd9525 100644
--- a/pkgs/development/python-modules/craft-providers/default.nix
+++ b/pkgs/development/python-modules/craft-providers/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "craft-providers";
-  version = "2.3.1";
+  version = "2.4.0";
 
   pyproject = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-providers";
     tag = version;
-    hash = "sha256-MeQOqw0F4OwaooHHrUh3qITTOFNXG1Qg1oJcYxRQTz0=";
+    hash = "sha256-frcRv+19czsZ948SEKfYsMUP6n9MbJv6gxXUAdwFw4Y=";
   };
 
   patches = [
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     # The urllib3 incompat: https://github.com/msabramo/requests-unixsocket/pull/69
     # This is already patched in nixpkgs.
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==75.2.0" "setuptools"
+      --replace-fail "setuptools==75.9.1" "setuptools"
   '';
 
   pythonRelaxDeps = [ "requests" ];
diff --git a/pkgs/development/python-modules/craft-providers/inject-snaps.patch b/pkgs/development/python-modules/craft-providers/inject-snaps.patch
index 37f9f2f82d7e..686a9b5caaa0 100644
--- a/pkgs/development/python-modules/craft-providers/inject-snaps.patch
+++ b/pkgs/development/python-modules/craft-providers/inject-snaps.patch
@@ -1,8 +1,8 @@
-diff --git a/craft_providers/base.py b/craft_providers/base.py
-index 3c914a2..d9c2cf9 100644
---- a/craft_providers/base.py
-+++ b/craft_providers/base.py
-@@ -655,37 +655,22 @@ class Base(ABC):
+diff --git i/craft_providers/base.py w/craft_providers/base.py
+index 00f56ec..302f359 100644
+--- i/craft_providers/base.py
++++ w/craft_providers/base.py
+@@ -655,40 +655,24 @@ class Base(ABC):
                      ),
                  )
  
@@ -21,6 +21,9 @@ index 3c914a2..d9c2cf9 100644
 -                            f" channel {snap.channel!r} in target environment."
 -                        ),
 -                        details=error.details,
+-                        resolution=(
+-                            "Check Snap store status at https://status.snapcraft.io"
+-                        ),
 -                    ) from error
 -            else:
 -                try:
@@ -38,20 +41,22 @@ index 3c914a2..d9c2cf9 100644
 -                        details=error.details,
 -                    ) from error
 +            try:
-+                channel = "latest/beta"
 +                snap_installer.install_from_store(
 +                    executor=executor,
 +                    snap_name=snap.name,
-+                    channel=channel,
++                    channel=snap.channel,
 +                    classic=snap.classic,
 +                )
 +            except SnapInstallationError as error:
 +                raise BaseConfigurationError(
 +                    brief=(
 +                        f"failed to install snap {snap.name!r} from store"
-+                        f" channel {channel!r} in target environment."
++                        f" channel {snap.channel!r} in target environment."
 +                    ),
 +                    details=error.details,
++                    resolution=(
++                        "Check Snap store status at https://status.snapcraft.io"
++                    ),
 +                ) from error
  
      def wait_until_ready(self, executor: Executor) -> None:
