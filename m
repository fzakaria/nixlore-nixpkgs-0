From: "ArisoN" <arison@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv-music: init at 0.29.1
Date: Tue, 29 Sep 2026 14:09:19 +0000
Message-ID: <568278.patch.e497fd04aa18@nixpkgs.nixlore.dev>
In-Reply-To: <568278@nixpkgs.nixlore.dev>
References: <568278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568278/commits/e497fd04aa1801d9ef2e784ba21698f2699857d6
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv-music/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpv-music/package.nix

diff --git a/pkgs/by-name/mp/mpv-music/package.nix b/pkgs/by-name/mp/mpv-music/package.nix
new file mode 100644
index 000000000000..0b12eb9df257
--- /dev/null
+++ b/pkgs/by-name/mp/mpv-music/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  mpv,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mpv-music";
+  version = "0.29.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FurqanHun";
+    repo = "mpv-music";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G0DUJzLi3LcigfVQuJ4E/tOj4EgK0DG2zMSh+Qnf2Aw=";
+  };
+
+  cargoHash = "sha256-h0/ZgKqM9AUEySpMcahDB0TJYGG079Akj4qTpLxVfzk=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = [ mpv ];
+
+  # These two tests isolate via XDG env vars, which the `directories` crate
+  # ignores on Darwin (paths are derived from $HOME/Library), so they fail there.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=test_user_flow_isolated_config_removal"
+    "--skip=test_user_flow_isolated_log_deletion"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/mpv-music \
+      --prefix PATH : ${lib.makeBinPath [ mpv ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A blazing-fast terminal music player and mpv-based music library browser with fuzzy search, metadata previews, and zero background daemons";
+    homepage = "https://github.com/FurqanHun/mpv-music";
+    changelog = "https://github.com/FurqanHun/mpv-music/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arison ];
+    mainProgram = "mpv-music";
+  };
+})
