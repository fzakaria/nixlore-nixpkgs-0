From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.google-play-scraper: init at 1.2.7
Date: Fri, 22 Aug 2025 17:25:11 +0000
Message-ID: <435936.patch.7a3d69cd5df9@nixpkgs.nixlore.dev>
In-Reply-To: <435936@nixpkgs.nixlore.dev>
References: <435936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435936/commits/7a3d69cd5df9b6715d3064f8fe4d038ad7e8fd97
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-play-scraper/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-play-scraper/default.nix

diff --git a/pkgs/development/python-modules/google-play-scraper/default.nix b/pkgs/development/python-modules/google-play-scraper/default.nix
new file mode 100644
index 000000000000..3821ff5c4a9b
--- /dev/null
+++ b/pkgs/development/python-modules/google-play-scraper/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage {
+  pname = "google-play-scraper";
+  version = "1.2.7-unstable-2024-06-07";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "JoMingyu";
+    repo = "google-play-scraper";
+    rev = "ce1df6d67e6d8c39826daac2f668808fc025f284";
+    hash = "sha256-6JUizAU0FEw4z5rZfJREAfZn2dBKakXYsCWFXm0iEhs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "google_play_scraper" ];
+
+  # requires internet connection to google play
+  doCheck = false;
+
+  meta = {
+    description = "Google play scraper for Python inspired by <facundoolano/google-play-scraper>";
+    homepage = "https://github.com/JoMingyu/google-play-scraper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 571ac8bf8356..f66d6ca1968e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7126,6 +7126,8 @@ self: super: with self; {
 
   google-photos-library-api = callPackage ../development/python-modules/google-photos-library-api { };
 
+  google-play-scraper = callPackage ../development/python-modules/google-play-scraper { };
+
   google-re2 = callPackage ../development/python-modules/google-re2 { };
 
   google-resumable-media = callPackage ../development/python-modules/google-resumable-media { };
