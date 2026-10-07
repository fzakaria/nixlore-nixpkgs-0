From: "Stanislaw Pitucha" <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dumppif: init at 1.0.0
Date: Wed, 07 Oct 2026 03:52:24 +0000
Message-ID: <571168.patch.2c797d310524@nixpkgs.nixlore.dev>
In-Reply-To: <571168@nixpkgs.nixlore.dev>
References: <571168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571168/commits/2c797d3105240dd632240f9998497a37e8661b03
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dumppif/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/du/dumppif/package.nix

diff --git a/pkgs/by-name/du/dumppif/package.nix b/pkgs/by-name/du/dumppif/package.nix
new file mode 100644
index 000000000000..428198fd7f04
--- /dev/null
+++ b/pkgs/by-name/du/dumppif/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dumppif";
+  version = "1.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "viraptor";
+    repo = "dumppif";
+    tag = finalAttrs.version;
+    hash = "sha256-uCWRH40PvLoDTs2RxGc33orOHOljVVXJNh3iODcbvIc=";
+  };
+
+  cargoHash = "sha256-zW9sKyzM9CyWsZ0e3he9lttqwtxGimzIyq0e67+88Bw=";
+
+  meta = {
+    mainProgram = "xcodebuild";
+    description = "Minimal implementation of xcodebuild which only provides -dumpPIF";
+    homepage = "https://github.com/viraptor/dumppif";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ viraptor ];
+    platforms = lib.platforms.unix;
+  };
+})
