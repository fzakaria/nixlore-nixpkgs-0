From: "Maaz Khokhar" <khokharmaaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] silicate: init at 1.1.0
Date: Sun, 05 Jul 2026 22:35:38 +0000
Message-ID: <538804.patch.a4d642f5646b@nixpkgs.nixlore.dev>
In-Reply-To: <538804@nixpkgs.nixlore.dev>
References: <538804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538804/commits/a4d642f5646b942f0e557be2edd02bcf70cbdeb9
X-GitHub-Login: idle-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++++++
 pkgs/tools/security/silicate/default.nix | 27 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/security/silicate/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 94da1f4183bf..8b04a7cf3ae1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22776,6 +22776,12 @@
     githubId = 101905225;
     name = "David Schneider";
   };
+  pure-sagacity = {
+    email = "khokharmaaz@gmail.com";
+    github = "pure-sagacity";
+    githubId = 74312880;
+    name = "Maaz Khokhar";
+  };
   purrpurrn = {
     email = "scrcpynovideoaudiocodecraw+nixpkgs@gmail.com";
     github = "purrpurrn";
diff --git a/pkgs/tools/security/silicate/default.nix b/pkgs/tools/security/silicate/default.nix
new file mode 100644
index 000000000000..6aa378254ac3
--- /dev/null
+++ b/pkgs/tools/security/silicate/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "silicate";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "pure-sagacity";
+    repo = "silicate";
+    rev = "v${version}";
+    hash = "sha256-mtP+W1DYWrzf29HqjsgWECcdxRf6zGtXVvyeyqLhl9E=";
+  };
+
+  cargoHash = "sha256-vqmhA/z+aUiSjbmVbpHoCP8T6YQCL+z8Vcix2eq3LIQ=";
+
+  meta = with lib; {
+    description = "a simple password manager, built for speed.";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ pure-sagacity ];
+    homepage = "https://silicate.maariz.org";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 287d06540253..cb482eecab04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7670,6 +7670,8 @@ with pkgs;
 
   sambaFull = samba4Full;
 
+  silicate = callPackage ../tools/security/silicate { };
+
   scalene = with python3Packages; toPythonApplication scalene;
 
   shairport-sync-airplay2 = shairport-sync.override {
