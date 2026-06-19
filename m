From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interval-tree: init at 3.1.1
Date: Fri, 19 Jun 2026 17:06:50 +0000
Message-ID: <533356.patch.faf8db43abfd@nixpkgs.nixlore.dev>
In-Reply-To: <533356@nixpkgs.nixlore.dev>
References: <533356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533356/commits/faf8db43abfd35ddc80859d9f8faf65ee7138d4d
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interval-tree/package.nix | 43 +++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/in/interval-tree/package.nix

diff --git a/pkgs/by-name/in/interval-tree/package.nix b/pkgs/by-name/in/interval-tree/package.nix
new file mode 100644
index 000000000000..71ce2ea68ead
--- /dev/null
+++ b/pkgs/by-name/in/interval-tree/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "interval-tree";
+  version = "3.1.1";
+
+  src = fetchFromGitHub {
+    owner = "5cript";
+    repo = "interval-tree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bSZ56EzzNy6gHgs8OptT/iBlf56RJz+09BE4WGGJpog=";
+  };
+
+  # interval-tree is a header only library
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/
+    cp -r $src/include/ $out/
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++ header only interval tree implementation";
+    maintainers = with lib.maintainers; [ aiyion ];
+    homepage = "https://github.com/5cript/interval-tree";
+    license = lib.licenses.cc0;
+    platforms = lib.platforms.all;
+  };
+})
