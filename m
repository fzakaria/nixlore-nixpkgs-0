From: "Maaz Khokhar" <khokharmaaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] silicate: init at 1.1
Date: Sun, 05 Jul 2026 07:09:26 +0000
Message-ID: <538593.patch.ef69af4b16c5@nixpkgs.nixlore.dev>
In-Reply-To: <538593@nixpkgs.nixlore.dev>
References: <538593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538593/commits/ef69af4b16c514e35c822330988e9741dd92d690
X-GitHub-Login: idle-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/silicate/default.nix | 34 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/security/silicate/default.nix

diff --git a/pkgs/tools/security/silicate/default.nix b/pkgs/tools/security/silicate/default.nix
new file mode 100644
index 000000000000..0d7f61bac9ee
--- /dev/null
+++ b/pkgs/tools/security/silicate/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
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
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = with lib; {
+    description = "Simple password manager built for speed";
+    homepage = "https://silicate.maariz.org";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ pure-sagacity ];
+    mainProgram = "silicate";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50b8184207a3..2c60f39259e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5376,6 +5376,8 @@ with pkgs;
   sbt-with-scala-native = callPackage ../development/tools/build-managers/sbt/scala-native.nix { };
   simpleBuildTool = sbt;
 
+  silicate = callPackage ../tools/security/silicate { };
+
   shake =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
     (
