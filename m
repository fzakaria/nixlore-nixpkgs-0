From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-sync-rs: init at 0.3.1
Date: Sat, 16 Aug 2025 07:08:54 +0000
Message-ID: <434160.patch.328e52be296e@nixpkgs.nixlore.dev>
In-Reply-To: <434160@nixpkgs.nixlore.dev>
References: <434160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434160/commits/328e52be296e1ca1cc84027e8ab1474f53243b9c
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sync-rs/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-sync-rs/package.nix

diff --git a/pkgs/by-name/gi/git-sync-rs/package.nix b/pkgs/by-name/gi/git-sync-rs/package.nix
new file mode 100644
index 000000000000..7d3fe1278580
--- /dev/null
+++ b/pkgs/by-name/gi/git-sync-rs/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  gitMinimal,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-sync-rs";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "colonelpanic8";
+    repo = "git-sync-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J52a10KE7GrR4EZjZiKdOOOeSe2uJiCYmUz1nVqC+Ec=";
+  };
+
+  cargoHash = "sha256-xhoGROOCU0rZIUqitVqQtdTKlgyb0ieAvkyMRFTao8s=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  checkFlags = lib.optionals stdenv.isDarwin [
+    # Integration test relies on Linux file watching semantics
+    "--skip=continuous_changes_starve_debounce"
+  ];
+
+  postInstall = ''
+    ln -s $out/bin/git-sync-rs $out/bin/git-sync-on-inotify
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Automatic git repository synchronization with file watching";
+    homepage = "https://github.com/colonelpanic8/git-sync-rs";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ imalison ];
+    mainProgram = "git-sync-rs";
+  };
+})
