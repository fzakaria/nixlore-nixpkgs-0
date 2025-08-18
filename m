From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bgutil-ytdlp-pot-provider: init at 1.2.2
Date: Mon, 18 Aug 2025 15:37:32 +0000
Message-ID: <434752.patch.4d7708a74a52@nixpkgs.nixlore.dev>
In-Reply-To: <434752@nixpkgs.nixlore.dev>
References: <434752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434752/commits/4d7708a74a529f15533b7874f85c424d3829de83
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bgutil-ytdlp-pot-provider/default.nix     | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix

diff --git a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
new file mode 100644
index 000000000000..2b067e2d7b40
--- /dev/null
+++ b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  yt-dlp,
+}:
+
+buildPythonPackage rec {
+  pname = "bgutil-ytdlp-pot-provider";
+  version = "1.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Brainicism";
+    repo = "bgutil-ytdlp-pot-provider";
+    tag = version;
+    hash = "sha256-KKImGxFGjClM2wAk/L8nwauOkM/gEwRVMZhTP62ETqY=";
+  };
+
+  sourceRoot = "${src.name}/plugin";
+
+  build-system = [ hatchling ];
+
+  dependencies = [ yt-dlp ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Proof-of-origin token provider plugin for yt-dlp";
+    homepage = "https://github.com/Brainicism/bgutil-ytdlp-pot-provider";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cd74042a1f0..e13f85efb59a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1845,6 +1845,8 @@ self: super: with self; {
 
   beziers = callPackage ../development/python-modules/beziers { };
 
+  bgutil-ytdlp-pot-provider = callPackage ../development/python-modules/bgutil-ytdlp-pot-provider { };
+
   bibtexparser = callPackage ../development/python-modules/bibtexparser { };
 
   bibtexparser_2 = callPackage ../development/python-modules/bibtexparser/2.nix { };
