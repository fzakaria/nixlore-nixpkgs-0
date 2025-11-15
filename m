From: "Producer Matt" <58014742+ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rayforce: init at 0-unstable-2025-11-10
Date: Sat, 15 Nov 2025 23:10:30 +0000
Message-ID: <462072.patch.cc44d7d10240@nixpkgs.nixlore.dev>
In-Reply-To: <462072@nixpkgs.nixlore.dev>
References: <462072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462072/commits/cc44d7d102409a52c03eb8c6163d9a5b1aebdb14
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayforce/package.nix | 43 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ra/rayforce/package.nix

diff --git a/pkgs/by-name/ra/rayforce/package.nix b/pkgs/by-name/ra/rayforce/package.nix
new file mode 100644
index 000000000000..43e1ba36c347
--- /dev/null
+++ b/pkgs/by-name/ra/rayforce/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  debug ? false,
+}:
+
+let
+  pname = if debug then "rayforce-debug" else "rayforce";
+  version = "0-unstable-2025-11-10";
+  rev = "0d3f37c";
+  hash = "sha256-3vgSC3BE2mxSp0EQtHUUzlNsXKjwnxgB6U83wTI0buU=";
+in
+clangStdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    inherit rev hash;
+    owner = "singaraiona";
+    repo = "rayforce";
+  };
+
+  buildFlags = [
+    (if debug then "debug" else "release")
+  ];
+
+  doCheck = true;
+  checkTarget = [ "tests" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp rayforce $out/bin
+  '';
+
+  meta = {
+    description = "Fast columnar database";
+    homepage = "https://github.com/singaraiona/rayforce";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ProducerMatt ];
+    mainProgram = "rayforce";
+    platforms = lib.platforms.x86_64;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc39c1553d5a..306db96873d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14450,4 +14450,6 @@ with pkgs;
   gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
     releaseChannel = "unstable";
   };
+
+  rayforce-debug = callPackage ../by-name/ra/rayforce/package.nix { debug = true; };
 }
