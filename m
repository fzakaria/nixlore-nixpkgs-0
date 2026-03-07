From: "snehasishcodes" <snehasishcodes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] better-screenshots: init at 0.1.3
Date: Sat, 07 Mar 2026 18:11:38 +0000
Message-ID: <497659.patch.444636659322@nixpkgs.nixlore.dev>
In-Reply-To: <497659@nixpkgs.nixlore.dev>
References: <497659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497659/commits/444636659322a3dd44d234706f98b01376d5afc7
X-GitHub-Login: snhsish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../by-name/be/better-screenshots/package.nix | 38 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/be/better-screenshots/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3afb70d5de9b..fc21cacb9450 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25180,6 +25180,12 @@
     githubId = 8686360;
     name = "Illia Shestakov";
   };
+  snhsish = {
+    email = "mail@snehasish.xyz";
+    github = "snhsish";
+    githubId = 113252136;
+    name = "Snehasish";
+  };
   snicket2100 = {
     github = "snicket2100";
     githubId = 57048005;
diff --git a/pkgs/by-name/be/better-screenshots/package.nix b/pkgs/by-name/be/better-screenshots/package.nix
new file mode 100644
index 000000000000..0e1637d336ff
--- /dev/null
+++ b/pkgs/by-name/be/better-screenshots/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "better-screenshots";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "snhsish";
+    repo = "better-screenshots";
+    tag = "v${version}";
+    hash = "sha256-bms9+RuzuEh6kBV7S4yjwXWBLUSPuu0ucD/riFm07E4=";
+  };
+
+  dependencies = [
+    python3Packages.setuptools
+    python3Packages.click
+    python3Packages.pillow
+    python3Packages.toml
+    python3Packages.pyyaml
+    python3Packages.requests
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Screenshot tool with image and background customizations plus configurable cloud uploads.";
+    mainProgram = "better-screenshots";
+    homepage = "https://github.com/snhsish/better-screenshots";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ snhsish ];
+  };
+}
