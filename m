From: "Producer Matt" <58014742+ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfetch: init at 0.1.0-unstable-2026-06-30
Date: Tue, 30 Jun 2026 18:38:16 +0000
Message-ID: <537145.patch.3dd7e76dadec@nixpkgs.nixlore.dev>
In-Reply-To: <537145@nixpkgs.nixlore.dev>
References: <537145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537145/commits/3dd7e76dadeca9231a20ec476e1fa39420e1727b
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfetch/package.nix | 77 ++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/li/libfetch/package.nix

diff --git a/pkgs/by-name/li/libfetch/package.nix b/pkgs/by-name/li/libfetch/package.nix
new file mode 100644
index 000000000000..04adbf59d309
--- /dev/null
+++ b/pkgs/by-name/li/libfetch/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  openssl,
+  gnumake,
+  fetchFromGitea,
+}:
+
+let
+  pname = "libfetch";
+  gitRev = "94465f087e10c933962139f3c72dbcc75a107943";
+in
+stdenv.mkDerivation {
+  inherit pname;
+  version = "0.1.0-unstable-2026-06-30";
+
+  # NOTE: binary doesn't depend on library output
+  outputs = [
+    "bin"
+    "dev"
+    "lib"
+    "out"
+    "devman"
+  ];
+
+  src = fetchFromGitea {
+    domain = "gitea.foss-daily.org";
+    owner = "kayoubi13";
+    repo = "libfetch";
+    rev = gitRev;
+    hash = "sha256-7EGCuXZ9qCgCoYWtpoQZzaP4SuEZYxShg2imy/0eMHs=";
+  };
+
+  nativeBuildInputs = [ gnumake ];
+  buildInputs = [ openssl ];
+
+  installTargets = [ "install" ];
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  postFixup = ''
+    mkdir -p ${placeholder "out"}/share/man/man3/ $bin $dev $lib $devman
+    cp $src/fetch.3 ${placeholder "out"}/share/man/man3/
+    cp -r ${placeholder "out"}/bin $bin/
+    cp -r ${placeholder "out"}/lib $lib/
+    cp -r ${placeholder "out"}/share $devman/
+
+    ls -la
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # passthru.tests = {
+  #   # NOTE(ProducerMatt): this is useful for checking for fails but it's overkill for
+  #   # hydra and very coarse. If FreeBSD has a test suite for fetch then I can't find it.
+  #   # TODO: make sure this actually counts as a failure if it doesn't finish
+  #   largeFileDownload = runCommand "${pname}-test-largeFileDownload" { } ''
+  #     fetch -o /dev/null https://proof.ovh.net/files/1Gb.dat
+  #   '';
+  # };
+
+  meta = with lib; {
+    description = "A Linux port of FreeBSD's libfetch library and fetch utility.";
+    homepage = "https://gitea.foss-daily.org/kayoubi13/libfetch";
+    changelog = "https://gitea.foss-daily.org/kayoubi13/libfetch/commit/${gitRev}";
+    license = licenses.bsd3;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "fetch";
+    maintainers = with maintainers; [
+      ProducerMatt
+      kayoubi13
+    ];
+  };
+}
