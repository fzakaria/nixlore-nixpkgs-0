From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sculpin: init at 3.3.1
Date: Sat, 03 Jan 2026 00:32:58 +0000
Message-ID: <476433.patch.1a1799214f72@nixpkgs.nixlore.dev>
In-Reply-To: <476433@nixpkgs.nixlore.dev>
References: <476433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476433/commits/1a1799214f7237f8036636d8a362380eeb30ef05
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sculpin/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sc/sculpin/package.nix

diff --git a/pkgs/by-name/sc/sculpin/package.nix b/pkgs/by-name/sc/sculpin/package.nix
new file mode 100644
index 000000000000..90adca3eab5d
--- /dev/null
+++ b/pkgs/by-name/sc/sculpin/package.nix
@@ -0,0 +1,30 @@
+{
+  fetchFromGitHub,
+  lib,
+  php,
+}:
+
+php.buildComposerProject2 rec {
+  __structuredAttrs = true;
+
+  pname = "sculpin";
+  version = "3.3.1";
+
+  src = fetchFromGitHub {
+    owner = "sculpin";
+    repo = "sculpin";
+    tag = version;
+    hash = "sha256-WoLqLe6UGzlDTRNpB75O2CT31EZkpHQZ6vPQIK/K/8Q=";
+  };
+
+  vendorHash = "sha256-y2W4GZNC7atxHkboNVWd2CWPDqWU2XIyWGC5Q47QqQs=";
+
+  meta = {
+    description = "PHP static site generator";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/sculpin/sculpin";
+    maintainers = with lib.maintainers; [ opdavies ];
+    inherit (php.meta) platforms;
+    mainProgram = "sculpin";
+  };
+}
