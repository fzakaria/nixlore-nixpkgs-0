From: "Juan Lago" <juan@leadsupply.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added humanshell package
Date: Mon, 29 Sep 2025 13:01:12 +0000
Message-ID: <447172.patch.43a7a3c93f36@nixpkgs.nixlore.dev>
In-Reply-To: <447172@nixpkgs.nixlore.dev>
References: <447172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447172/commits/43a7a3c93f366964e0e3bb258fb9ae30fda7ffe6
X-GitHub-Login: juanparati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 +++++
 pkgs/by-name/hs/humanshell/package.nix | 34 ++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/hs/humanshell/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ad373cd39fc5..2ba0e91ce696 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12881,6 +12881,12 @@
     githubId = 810075;
     name = "Juan Rodal";
   };
+  juanparati = {
+    email = "juanparati@gmail.com";
+    github = "juanparati";
+    githubId = 835173;
+    name = "Juan Lago"
+  };
   juboba = {
     email = "juboba@gmail.com";
     github = "juboba";
diff --git a/pkgs/by-name/hs/humanshell/package.nix b/pkgs/by-name/hs/humanshell/package.nix
new file mode 100644
index 000000000000..64fa93a8b503
--- /dev/null
+++ b/pkgs/by-name/hs/humanshell/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "humanshell";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "juanparati";
+    repo = "humanshell";
+    rev = "v${version}";
+    sha256 = "sha256-u2aCZVfh5ag6/AN6x9ewVxl21f9UwJ6rudtwK9VRQ4c=";
+  };
+
+  cargoHash = "sha256-4oyP8oXscmbiZRAK22RwZ5k6vgrCSWAq58SVf3m9zzg=";
+
+  meta = with lib; {
+    description = "Translate human expressions into shell expressions";
+    homepage = "https://github.com/juanparati/humanshell";
+    license = with licenses; [
+      mit
+    ];
+    maintainers = [ maintainers.juanparati ];
+    platforms = platforms.unix;
+    longDescription = ''
+      A command-line tool that translates human expressions into shell commands
+      using the Anthropic API and Open AI API.
+    '';
+    mainProgram = "hs";
+  };
+}
