From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uniqtoo: init at 0.3.0
Date: Mon, 10 Nov 2025 19:07:15 +0000
Message-ID: <460431.patch.fba4c094c30c@nixpkgs.nixlore.dev>
In-Reply-To: <460431@nixpkgs.nixlore.dev>
References: <460431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460431/commits/fba4c094c30caf53c3368f65d0109da76947f5be
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: adam <me@adamperkowski.dev>
---
 pkgs/by-name/un/uniqtoo/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/un/uniqtoo/package.nix

diff --git a/pkgs/by-name/un/uniqtoo/package.nix b/pkgs/by-name/un/uniqtoo/package.nix
new file mode 100644
index 000000000000..746289b3dc38
--- /dev/null
+++ b/pkgs/by-name/un/uniqtoo/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uniqtoo";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "JakeWharton";
+    repo = "uniqtoo";
+    tag = finalAttrs.version;
+    hash = "sha256-Gu5nkSavZuowayLVS2c1eQKeJQ6cDjoiM4M1/3U/LTA=";
+  };
+
+  cargoHash = "sha256-PwEplSiFw+MNY61V2q9EhyYARQuaHvZ74Iv41dTVWIY=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A version of `sort | uniq -c` with output that updates in real-time as each line is parsed";
+    homepage = "https://github.com/JakeWharton/uniqtoo";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ starsep ];
+  };
+})
