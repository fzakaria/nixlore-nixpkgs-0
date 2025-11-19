From: "gnuvalerie" <240524768+gnuvalerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Initial of package and added myself as maintainer.
Date: Wed, 19 Nov 2025 17:02:59 +0000
Message-ID: <463239.patch.c2b83d456850@nixpkgs.nixlore.dev>
In-Reply-To: <463239@nixpkgs.nixlore.dev>
References: <463239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239/commits/c2b83d4568507f4604a166dfdf024c6d207bef0b
X-GitHub-Login: gnuvalerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++++
 pkgs/by-name/ni/nitchrevived/package.nix | 39 ++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ni/nitchrevived/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 20034eaa464f..4106b33c5951 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9607,6 +9607,12 @@
     github = "gmacon";
     githubId = 238853;
   };
+  gnuvalerie = {
+    email = "git@val.8shield.net";
+    name = "Valerie";
+    githubId = 240524768;
+    github = "gnuvalerie";
+  };
   gnxlxnxx = {
     email = "gnxlxnxx@web.de";
     github = "gnxlxnxx";
diff --git a/pkgs/by-name/ni/nitchrevived/package.nix b/pkgs/by-name/ni/nitchrevived/package.nix
new file mode 100644
index 000000000000..8854491fe5a7
--- /dev/null
+++ b/pkgs/by-name/ni/nitchrevived/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nimble,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nitchrevived";
+  version = "0.1.7.5";
+
+  src = fetchFromGitHub {
+    owner = "gnuvalerie";
+    repo = "nitchrevived";
+    tag = "${version}";
+    sha256 = "sha256-R0grP4QcQeTvUAvSYCAxwD0Nw3fEXPWP3ImE60lK3QA=";
+  };
+
+  nativeBuildInputs = [ nimble ];
+
+  buildPhase = ''
+    export HOME=$TMPDIR
+    cd src
+    nimble build -d:release -d:danger --opt:speed --passC:-march=native --passC:-O3 --passL:-s
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp nitchrevived $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "Incredibly fast system fetch written in Nim";
+    homepage = "https://github.com/gnuvalerie/nitchrevived";
+    license = licenses.mit;
+    maintainers = [ maintainers.gnuvalerie ];
+    platforms = platforms.linux;
+  };
+}
