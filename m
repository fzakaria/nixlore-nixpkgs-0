From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp-nightly: init at 2026.07.04-unstable-2026-08-15
Date: Sat, 15 Aug 2026 23:49:12 +0000
Message-ID: <553155.patch.51884cdcc9ec@nixpkgs.nixlore.dev>
In-Reply-To: <553155@nixpkgs.nixlore.dev>
References: <553155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553155/commits/51884cdcc9ecc33ee168935a24d99b03fec2f88f
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp-nightly/package.nix | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/yt/yt-dlp-nightly/package.nix

diff --git a/pkgs/by-name/yt/yt-dlp-nightly/package.nix b/pkgs/by-name/yt/yt-dlp-nightly/package.nix
new file mode 100644
index 000000000000..999b79b860c2
--- /dev/null
+++ b/pkgs/by-name/yt/yt-dlp-nightly/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  yt-dlp,
+}:
+
+yt-dlp.overrideAttrs (
+  finalAttrs: previousAttrs: {
+    pname = "yt-dlp-nightly";
+    version = "2026.07.04-unstable-2026-08-15";
+
+    src = fetchFromGitHub {
+      inherit (previousAttrs.src) owner repo;
+      rev = "d2dcbfc5747190ad83093c7364491526bb724516";
+      hash = "sha256-yW1Cc7y6/w9nYPrDA3rcsv5ddh6pGrIIJcCTVWQS5YM=";
+    };
+
+    postPatch = ''
+      version=${lib.replaceString "-" "." finalAttrs.version}
+      prefix=*unstable.
+      version="''${version#$prefix}"
+      python devscripts/update-version.py -c nightly -r NixOS/nixpkgs $version
+    ''
+    + previousAttrs.postPatch;
+
+    passthru = previousAttrs.passthru // {
+      updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    };
+
+    meta = previousAttrs.meta // {
+      changelog = "https://github.com/yt-dlp/yt-dlp-nightly-builds/releases";
+      maintainers = previousAttrs.meta.maintainers ++ (with lib.maintainers; [ RoGreat ]);
+    };
+  }
+)
