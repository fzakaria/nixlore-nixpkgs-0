From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] eris-go: drop
Date: Mon, 01 Sep 2025 11:56:41 +0000
Message-ID: <439158.patch.9ccf572f994f@nixpkgs.nixlore.dev>
In-Reply-To: <439158@nixpkgs.nixlore.dev>
References: <439158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439158/commits/9ccf572f994fe61b3af61318420e932b49adeabd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/eris-go/package.nix | 46 -----------------------------
 pkgs/top-level/aliases.nix          |  2 ++
 2 files changed, 2 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/er/eris-go/package.nix

diff --git a/pkgs/by-name/er/eris-go/package.nix b/pkgs/by-name/er/eris-go/package.nix
deleted file mode 100644
index c0f833a94e8d..000000000000
--- a/pkgs/by-name/er/eris-go/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitea,
-  nixosTests,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "eris-go";
-  version = "20241028";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "eris";
-    repo = "eris-go";
-    rev = version;
-    hash = "sha256-v4pN+fVwYoir3GLneWhg/azsg7ifvcKAksoqDkkQGwk=";
-  };
-
-  vendorHash = "sha256-0BI4U9p4R7umyXtHAQBLa5t5+ni4dDndLNXgTIAMsqw=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    install -D *.1.gz -t $man/share/man/man1
-    installShellCompletion --cmd eris-go \
-      --fish completions/eris-go.fish
-  '';
-
-  env.skipNetworkTests = true;
-
-  passthru.tests = { inherit (nixosTests) eris-server; };
-
-  meta = src.meta // {
-    description = "Implementation of ERIS for Go";
-    homepage = "https://codeberg.org/eris/eris-go";
-    license = lib.licenses.bsd3;
-    mainProgram = "eris-go";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7155fddfd0d3..2abae853f36a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -841,6 +841,8 @@ mapAliases {
   ephemeral = throw "'ephemeral' has been archived upstream since 2022-04-02"; # added 2025-04-12
   epoxy = throw "'epoxy' has been renamed to/replaced by 'libepoxy'"; # Converted to throw 2024-10-17
 
+  eris-go = throw "'eris-go' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
+
   erlang_24 = throw "erlang_24 has been removed as it is unmaintained upstream";
   erlang_27-rc3 = throw "erlang_27-rc3 has been removed in favor of erlang_27"; # added 2024-05-20
   erlang_nox = throw "erlang_nox has been removed in favor of beam_minimal.packages.erlang or beamMinimalPackages.erlang"; # added 2025-04-01
