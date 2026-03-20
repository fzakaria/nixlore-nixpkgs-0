From: "roaming" <wilhelmus4321@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixedit: init at 0.1.0
Date: Fri, 20 Mar 2026 20:00:39 +0000
Message-ID: <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
In-Reply-To: <501736@nixpkgs.nixlore.dev>
References: <501736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501736/commits/fc561f5ef8dc38e3e12f8e2b8346a928ffdf7008
X-GitHub-Login: roamingparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 ++++
 pkgs/by-name/ni/nixedit/package.nix | 52 +++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixedit/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4b13f7911470..685afe4243f9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23105,6 +23105,12 @@
     name = "Michele Guerini Rocco";
     keys = [ { fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450"; } ];
   };
+  roamingparrot = {
+    email = "roamingparrot@protonmail.com";
+    github = "roamingparrot";
+    githubId = 190113561;
+    name = "roamingparrot";
+  };
   roastiek = {
     email = "r.dee.b.b@gmail.com";
     github = "roastiek";
diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
new file mode 100644
index 000000000000..d49d7e56b454
--- /dev/null
+++ b/pkgs/by-name/ni/nixedit/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ncurses,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixedit";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "roamingparrot";
+    repo = "nixos-config-manager";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-BF1PcsD1iXjLrbfioa7OIkb/YhN3IGWnHzlHk+1pScc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ ncurses ];
+
+  strictDeps = true;
+
+  preConfigure = ''
+    cd src
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D nixedit --target-directory=$out/bin
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for managing NixOS packages";
+    longDescription = ''
+      nixedit is a terminal-based user interface for searching, installing,
+      and removing NixOS packages by directly editing your Nix configuration files.
+      It provides an intuitive way to manage your system packages without
+      manually editing configuration files.
+    '';
+    homepage = "https://github.com/roamingparrot/nixos-config-manager";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ roamingparrot ];
+    mainProgram = "nixedit";
+    platforms = lib.platforms.linux;
+  };
+})
