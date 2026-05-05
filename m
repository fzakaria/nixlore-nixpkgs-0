From: "Ludwig" <ludwig-geyer@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcmojave-cursors: init at 0-unstable-2026-05-05
Date: Tue, 05 May 2026 19:02:10 +0000
Message-ID: <516977.patch.2fd13d46e192@nixpkgs.nixlore.dev>
In-Reply-To: <516977@nixpkgs.nixlore.dev>
References: <516977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516977/commits/2fd13d46e1922bc8f022f6219caf4463506b7758
X-GitHub-Login: cooukiez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcmojave-cursors/package.nix | 34 ++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcmojave-cursors/package.nix

diff --git a/pkgs/by-name/mc/mcmojave-cursors/package.nix b/pkgs/by-name/mc/mcmojave-cursors/package.nix
new file mode 100644
index 000000000000..4642639df77c
--- /dev/null
+++ b/pkgs/by-name/mc/mcmojave-cursors/package.nix
@@ -0,0 +1,34 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "mcmojave-cursors";
+  version = "0-unstable-2026-05-05";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "McMojave-cursors";
+    rev = "7d0bfc1f91028191cdc220b87fd335a235ee4439";
+    sha256 = "sha256-4YqSucpxA7jsuJ9aADjJfKRPgPR89oq2l0T1N28+GV0=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/McMojave-cursors
+    cp -pr dist/* $out/share/icons/McMojave-cursors/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "McMojave GTK cursor theme";
+    homepage = "https://github.com/vinceliuice/McMojave-cursors";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cooukiez ];
+  };
+}
