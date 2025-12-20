From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.spotifyaio: fix version
Date: Sat, 20 Dec 2025 20:37:07 +0000
Message-ID: <472810.patch.0f7432b07fcb@nixpkgs.nixlore.dev>
In-Reply-To: <472810@nixpkgs.nixlore.dev>
References: <472810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472810/commits/0f7432b07fcb5499d7be0ac07b7b39c0916f698f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spotifyaio/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/spotifyaio/default.nix b/pkgs/development/python-modules/spotifyaio/default.nix
index 5fafd5db1f8f..2a30b318ca8a 100644
--- a/pkgs/development/python-modules/spotifyaio/default.nix
+++ b/pkgs/development/python-modules/spotifyaio/default.nix
@@ -29,6 +29,12 @@ buildPythonPackage rec {
     hash = "sha256-wl8THtmdJ2l6XNDtmmnk/MF+qTZL0UsbL8o6i/Vwf5k=";
   };
 
+  postPatch = ''
+    # Version is wrong and not properly set by upstream's workflow
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.2.0"' 'version = "${version}"'
+  '';
+
   build-system = [ poetry-core ];
 
   dependencies = [
