From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vmTools: add init-system-helpers to the Debian/Ubuntu base packages
Date: Wed, 07 Oct 2026 21:41:14 +0000
Message-ID: <571513.patch.8dbddcbdaeeb@nixpkgs.nixlore.dev>
In-Reply-To: <571513@nixpkgs.nixlore.dev>
References: <571513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571513/commits/8dbddcbdaeeb5d10954fdfa8bb04581f5a8cf85f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that ship a service call update-rc.d from their maintainer
scripts, and init-system-helpers provides it. Without it, adding nginx to
an image left nginx, nginx-common and initscripts half-configured.
fillDiskWithDebs ignores dpkg's errors, so the image still built.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 65511456ad4f..86875ddaf702 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1557,6 +1557,9 @@ let
   commonDebPackages = [
     "base-passwd"
     "dpkg"
+    # Provides update-rc.d, which the installation scripts of packages
+    # that ship a service call.
+    "init-system-helpers"
     "libc6-dev"
     "perl"
     "bash"
