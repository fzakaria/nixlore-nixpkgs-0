From: "Linbreux" <29354411+Linbreux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshp: init at v1.1.3
Date: Thu, 04 Sep 2025 12:55:45 +0000
Message-ID: <440151.patch.9e6100da4881@nixpkgs.nixlore.dev>
In-Reply-To: <440151@nixpkgs.nixlore.dev>
References: <440151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440151/commits/9e6100da488127a34298a9efc7412e5fa7c4a6c6
X-GitHub-Login: Linbreux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshp/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ss/sshp/package.nix

diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
new file mode 100644
index 000000000000..c6da3a365c0a
--- /dev/null
+++ b/pkgs/by-name/ss/sshp/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sshp";
+  version = "v1.1.3";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "bahamas10";
+    repo = "sshp";
+    rev = version;
+    hash = "sha256-E7nt+t1CS51YG16371LEPtQxHTJ54Ak+r0LP0erC9Mk=";
+  };
+
+  buildInputs = [ ncurses ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp sshp $out/bin/
+
+    mkdir -p $out/share/man/man1
+    cp man/sshp.1 $out/share/man/man1/
+  '';
+
+  meta = with lib; {
+    description = "Parallel SSH Executor";
+    homepage = "https://github.com/bahamas10/sshp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ linbreux ];
+  };
+}
