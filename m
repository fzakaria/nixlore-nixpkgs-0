From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-rss-feed: init at 1.7.0
Date: Sun, 09 Aug 2026 14:30:29 +0000
Message-ID: <550807.patch.a0cbda756976@nixpkgs.nixlore.dev>
In-Reply-To: <550807@nixpkgs.nixlore.dev>
References: <550807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550807/commits/a0cbda756976586ea61c180ce98736f44d4ed572
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/md/mdbook-rss-feed/package.nix

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
new file mode 100644
index 000000000000..ceba9a055426
--- /dev/null
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mdbook-rss-feed";
+  version = "1.7.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "saylesss88";
+    repo = "mdbook-rss-feed";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uIEl9lHHsTMV+ft9Zn42zzL1A8HRV17zuf/FBh973/E=";
+  };
+
+  cargoHash = "sha256-/tm0rciW4Nif3nfAokZ1P2eDkC1hXY6owccyev+kVZ0=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "mdBook preprocessor that generates a full-content RSS 2.0 feed";
+    homepage = "https://github.com/saylesss88/mdbook-rss-feed";
+    changelog = "https://github.com/saylesss88/mdbook-rss-feed/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+      pinage404
+    ];
+    mainProgram = "mdbook-rss-feed";
+  };
+})
