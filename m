From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidhash: init at 3
Date: Mon, 25 May 2026 12:58:34 +0000
Message-ID: <524005.patch.e20457e76aa4@nixpkgs.nixlore.dev>
In-Reply-To: <524005@nixpkgs.nixlore.dev>
References: <524005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524005/commits/e20457e76aa47349313c423437a68f21612a434d
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidhash/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ra/rapidhash/package.nix

diff --git a/pkgs/by-name/ra/rapidhash/package.nix b/pkgs/by-name/ra/rapidhash/package.nix
new file mode 100644
index 000000000000..ddf2f5b7673a
--- /dev/null
+++ b/pkgs/by-name/ra/rapidhash/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rapidhash";
+  version = "3";
+  src = fetchFromGitHub {
+    owner = "Nicoshev";
+    repo = "rapidhash";
+    tag = "rapidhash_v${finalAttrs.version}";
+    hash = "sha256-3J5/R3TcIqMkhst6sAxS3X/ZC7C5Jl60nPPMVyaugzc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 *.h -t $out/include/rapidhash
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Very fast, high quality, platform-independent hashing algorithm libraries for C++";
+    homepage = "https://github.com/Nicoshev/rapidhash/";
+    license = [ lib.licenses.mit ];
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.jackr ];
+  };
+})
