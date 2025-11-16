From: "ritishDas" <ritishdas116@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] added-astm
Date: Sun, 16 Nov 2025 17:38:44 +0000
Message-ID: <462308.patch.1bda1808f0a9@nixpkgs.nixlore.dev>
In-Reply-To: <462308@nixpkgs.nixlore.dev>
References: <462308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462308/commits/1bda1808f0a9f6728d654c05ef5828c34721365e
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  5 ++++
 pkgs/by-name/as/astm/package.nix | 43 ++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/as/astm/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d57d8e157777..cbc7842d03ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5804,6 +5804,11 @@
     githubId = 97746;
     name = "Raphael Das Gupta";
   };
+  ritishDas = {
+    email = "ritishdas116@outlook.com";
+    name = "Ritish";
+    github = "ritishDas";
+  };
   das_j = {
     email = "janne@hess.ooo";
     matrix = "@janne.hess:helsinki-systems.de";
diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
new file mode 100644
index 000000000000..b748cb883efd
--- /dev/null
+++ b/pkgs/by-name/as/astm/package.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, gcc
+, lib
+, nlohmann_json
+, fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "astm";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "ritishDas";
+   rev = "master";
+    repo = "astm";
+    hash = "sha256-ZBg2MHAD5CVzaG4kwO447I78x/ZZKoJw/6ZFYp5EW9w=";
+  };
+
+  nativeBuildInputs = [ gcc ];
+  buildInputs = [ nlohmann_json ];
+
+  buildPhase = ''
+    mkdir -p build
+    g++ -std=c++17 -O2 astm.cpp -o build/astm
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m755 build/astm $out/bin/
+
+    mkdir -p $out/share/bash-completion/completions
+    install -m644 completions/astm.bash \
+      $out/share/bash-completion/completions/astm
+  '';
+
+  meta = {
+    description = "Asset Manager (astm)";
+    homepage = "https://github.com/ritishDas/astm";
+    license = lib.licenses.mit; # or whatever applies
+    maintainers = with lib.maintainers; [ ritishDas ];
+    platforms = lib.platforms.linux;
+  };
+}
