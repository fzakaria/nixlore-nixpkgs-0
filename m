From: "Alin" <alin@alin.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectdo: init at 1.0.0
Date: Sat, 20 Sep 2025 17:18:14 +0000
Message-ID: <444705.patch.beb52b7f7969@nixpkgs.nixlore.dev>
In-Reply-To: <444705@nixpkgs.nixlore.dev>
References: <444705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444705/commits/beb52b7f7969937081603e3e021a00964270e5cf
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectdo/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/pr/projectdo/package.nix

diff --git a/pkgs/by-name/pr/projectdo/package.nix b/pkgs/by-name/pr/projectdo/package.nix
new file mode 100644
index 000000000000..e2f1e500dfa2
--- /dev/null
+++ b/pkgs/by-name/pr/projectdo/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  nix-update-script,
+}:
+stdenv.mkDerivation rec {
+  pname = "projectdo";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "paldepind";
+    repo = "projectdo";
+    tag = "v${version}";
+    hash = "sha256-bdSwpfHipL1fuXjvVifaKNV477JENYu7SxKMpk3ZP6o=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    ncurses # for `tput`
+  ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    install -D functions/* -t $out/share/fish/vendor_functions.d
+    install -D completions/* -t $out/share/fish/vendor_completions.d
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Context-aware single-letter project commands to speed up your terminal workflow";
+    homepage = "https://github.com/paldepind/projectdo";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ alinnow ];
+    mainProgram = "projectdo";
+    platforms = lib.platforms.all;
+  };
+}
