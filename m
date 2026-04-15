From: "Alice Liddel" <sheepos@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] areofyl-fetch: init at 1.0.0
Date: Wed, 15 Apr 2026 16:44:57 +0000
Message-ID: <510352.patch.8657c6f0eadf@nixpkgs.nixlore.dev>
In-Reply-To: <510352@nixpkgs.nixlore.dev>
References: <510352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510352/commits/8657c6f0eadf78c5472bc18c2b640a81b0df499c
X-GitHub-Login: petalmaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  5 ++++
 pkgs/by-name/fe/fetch-3d/package.nix | 41 ++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/fe/fetch-3d/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 410e5fe28876..96d63e31501d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22762,6 +22762,11 @@
     githubId = 77415970;
     name = "Redhawk";
   };
+  redhood = {
+     name = "Alice Liddell"
+     github = "red-hood-woods"
+     githubId = "258934709"
+  };
   redianthus = {
     github = "redianthus";
     githubId = 16472988;
diff --git a/pkgs/by-name/fe/fetch-3d/package.nix b/pkgs/by-name/fe/fetch-3d/package.nix
new file mode 100644
index 000000000000..0dc889d31fa8
--- /dev/null
+++ b/pkgs/by-name/fe/fetch-3d/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, fastfetch
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fetch-3d";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "areofyl";
+    repo = "fetch";
+    rev = "master";
+    hash = "sha256-ybqmVtCAtP0Pg8ZmrW/boVUMnTfe4o+D9eAy/unqZ1w=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ fastfetch ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    make install PREFIX=$out
+    
+    wrapProgram $out/bin/fetch \
+      --prefix PATH : ${lib.makeBinPath [ fastfetch ]}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An animated 3D fetch tool for your terminal";
+    homepage = "https://github.com/areofyl/fetch";
+    license = licenses.isc;
+    platforms = platforms.linux;
+    mainProgram = "fetch";
+    maintainers = with maintainers; [ red-hood-woods ]; 
+  };
+}
\ No newline at end of file
