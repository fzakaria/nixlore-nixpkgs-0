From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] lichess-external-engine: init at a6ef15a
Date: Sat, 07 Feb 2026 11:39:17 +0000
Message-ID: <487931.patch.a5cfd31224ec@nixpkgs.nixlore.dev>
In-Reply-To: <487931@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931/commits/a5cfd31224ece636641769ac70920188c1cf1c5b
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/lichess-external-engine/package.nix    | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/lichess-external-engine/package.nix

diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix
new file mode 100644
index 000000000000..8cc69ee82d0d
--- /dev/null
+++ b/pkgs/by-name/li/lichess-external-engine/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  requests,
+}:
+
+buildPythonApplication (finalAttrs: {
+  pname = "lichess-external-engine";
+  version = "a6ef15a8e395eb609535857aabf18837ea7696cf";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "lichess-org";
+    repo = "external-engine";
+    rev = finalAttrs.version;
+    sha256 = "18dwzrcvzycmgjsij3lyrih0n1824kv87bl3bl7f4zg9rr46ksci";
+  };
+
+  dependencies = [
+    requests
+  ];
+
+  doBuild = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -Dm755 example-provider.py $out/bin/lichess-external-engine
+
+    runHook postInstall
+  '';
+
+  # Basic smoke test: --help should succeed.
+  installCheckPhase = ''
+    $out/bin/lichess-external-engine --help
+  '';
+
+  meta = with lib; {
+    description = "Using engines running outside of the browser for analysis on lichess";
+    homepage = "https://github.com/lichess-org/external-engine";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ malix ];
+    mainProgram = "lichess-external-engine";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67006642952f..48d88c5a63ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2455,6 +2455,8 @@ with pkgs;
 
   licensee = callPackage ../tools/package-management/licensee { };
 
+  lichess-external-engine = python3Packages.callPackage ../by-name/li/lichess-external-engine/package.nix { };
+
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
 
   liquidctl = with python3Packages; toPythonApplication liquidctl;
