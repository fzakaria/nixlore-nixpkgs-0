From: "snehasishcodes" <snehasishcodes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] better-screenshots: init at 0.1.0
Date: Wed, 04 Mar 2026 11:07:14 +0000
Message-ID: <496538.patch.ff93892645c3@nixpkgs.nixlore.dev>
In-Reply-To: <496538@nixpkgs.nixlore.dev>
References: <496538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496538/commits/ff93892645c3bf57af78741fe4d43a685b60baa4
X-GitHub-Login: snhsish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/better-screenshots/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/applications/misc/better-screenshots/default.nix

diff --git a/pkgs/applications/misc/better-screenshots/default.nix b/pkgs/applications/misc/better-screenshots/default.nix
new file mode 100644
index 000000000000..efc12bad4a26
--- /dev/null
+++ b/pkgs/applications/misc/better-screenshots/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, grim
+, slurp
+, wl-clipboard
+, makeWrapper
+, click
+, pillow
+, toml
+, pyyaml
+, requests
+, setuptools
+}:
+
+buildPythonPackage {
+  pname = "better-screenshots";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "snxhasish";
+    repo = "better-screenshots";
+    rev = "2f834716edd4a80504bacdbd3ddc24c1d63a20af";
+    hash = "sha256-8iydpppaonyj+pJDdjG7tFG9hKLNjey/DZenQAyubMk=";
+  };
+
+  format = "pyproject";
+
+  buildInputs = [
+    setuptools
+  ];
+
+  dependencies = [
+    click
+    pillow
+    toml
+    pyyaml
+    requests
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/better-screenshots \
+      --prefix PATH : "${lib.makeBinPath [ grim slurp wl-clipboard ]}"
+  '';
+
+  meta = with lib; {
+    description = "CLI screenshot tool for Linux with background customization";
+    homepage = "https://github.com/snxhasish/better-screenshots";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d57ac640cf35..6b63d59e75bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9297,6 +9297,8 @@ with pkgs;
 
   bfcal = libsForQt5.callPackage ../applications/misc/bfcal { };
 
+  better-screenshots = python3Packages.callPackage ../applications/misc/better-screenshots { };
+
   bitlbee = callPackage ../applications/networking/instant-messengers/bitlbee { };
   bitlbee-plugins = callPackage ../applications/networking/instant-messengers/bitlbee/plugins.nix { };
 
