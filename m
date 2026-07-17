From: "Cesatorii" <cesatorii.alt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nls-cli: init at 0.8.0
Date: Fri, 17 Jul 2026 17:39:52 +0000
Message-ID: <543004.patch.5f075b390780@nixpkgs.nixlore.dev>
In-Reply-To: <543004@nixpkgs.nixlore.dev>
References: <543004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543004/commits/5f075b3907805a644a4b90153bc37edea6beb291
X-GitHub-Login: Cesatorii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 ++++++
 pkgs/by-name/nl/nls-cli/package.nix | 32 +++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/nl/nls-cli/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fbc686a01017..47723e22c786 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4795,6 +4795,12 @@
     githubId = 543423;
     name = "Alex Wied";
   };
+  Cesatorii = {
+    email = "cesatorii.alt@protonmail.com";
+    name = "Cesatorii";
+    github = "Cesatorii";
+    githubId = 90511595;
+  };
   cfouche = {
     email = "chaddai.fouche@gmail.com";
     github = "Chaddai";
diff --git a/pkgs/by-name/nl/nls-cli/package.nix b/pkgs/by-name/nl/nls-cli/package.nix
new file mode 100644
index 000000000000..3060ae732474
--- /dev/null
+++ b/pkgs/by-name/nl/nls-cli/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "nls-cli";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nolight132";
+    repo = "nls";
+    rev = "v${version}";
+    hash = "sha256-kY/57F/k2Geei3WPC49HwDJl7B8frNiQugP04wHw50A=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-LgheQyb3W8wkqZT3fR9BWFHzh1U4I42AJktc292f6sc=";
+
+  subPackages = [ "cmd/nls" ];
+
+  meta = {
+    description = "nls: a pretty ls alternative with Git status and directory sizes";
+    homepage = "https://github.com/nolight132/nls";
+    license = lib.licenses.mit;
+    mainProgram = "nls";
+    maintainers = [ lib.maintainers.Cesatorii ];
+  };
+}
