From: "Ikhsan Satriadi" <ikhsan3adi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lyrachi: init at 0.5.0
Date: Wed, 02 Dec 2026 02:29:07 +0000
Message-ID: <596379.patch.b26f17888635@nixpkgs.nixlore.dev>
In-Reply-To: <596379@nixpkgs.nixlore.dev>
References: <596379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596379/commits/b26f17888635f70bda135b3fd9af8584852671b5
X-GitHub-Login: ikhsan3adi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lyrachi/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ly/lyrachi/package.nix

diff --git a/pkgs/by-name/ly/lyrachi/package.nix b/pkgs/by-name/ly/lyrachi/package.nix
new file mode 100644
index 000000000000..1b5234c90825
--- /dev/null
+++ b/pkgs/by-name/ly/lyrachi/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  sqlite,
+}:
+
+let
+  version = "0.5.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "lyrachi";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "ikhsan3adi";
+    repo = "lyrachi";
+    tag = "v${version}";
+    hash = "sha256-lSAV2kstrxY2onDTwZrmQ6cA7yeDTI58Ha6QESuu0OI=";
+  };
+
+  cargoHash = "sha256-MdQevJjH31SsKKVKwxaBuuaxOIkFQo/BznXTseUG8Do=";
+
+  buildFeatures = [ "experimental-providers" ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
+
+  # These spawn the hard-coded /bin/sleep, which the build sandbox lacks.
+  # The dod_6 checks are draw-performance benchmarks meant for release CI.
+  checkFlags = [
+    "--skip"
+    "run_process_times_out_and_kills_the_child"
+    "--skip"
+    "run_process_honours_cancellation"
+    "--skip"
+    "dod_6"
+  ];
+
+  meta = {
+    description = "Synchronized lyrics with animated visual stages in your terminal";
+    homepage = "https://github.com/ikhsan3adi/lyrachi";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ikhsan3adi ];
+    mainProgram = "lyrachi";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
