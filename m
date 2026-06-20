From: "jcvega" <jcvega0b1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hypr-relay: init at 0.3.0
Date: Sat, 20 Jun 2026 06:37:18 +0000
Message-ID: <533520.patch.c392b0814a73@nixpkgs.nixlore.dev>
In-Reply-To: <533520@nixpkgs.nixlore.dev>
References: <533520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533520/commits/c392b0814a73c1cd6a7a2d299297d27258b71010
X-GitHub-Login: Vega-0b1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-4-6)
---
 pkgs/by-name/hy/hypr-relay/package.nix | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/hy/hypr-relay/package.nix

diff --git a/pkgs/by-name/hy/hypr-relay/package.nix b/pkgs/by-name/hy/hypr-relay/package.nix
new file mode 100644
index 000000000000..2ecb99875b36
--- /dev/null
+++ b/pkgs/by-name/hy/hypr-relay/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  __structuredAttrs = true;
+
+  pname = "hypr-relay";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Vega-0b1";
+    repo = "hypr-relay";
+    rev = "v0.3.0";
+    hash = "sha256-IYiUwekQS6cSZ/S/jy6IOmPQOhMRlJpPF5aDS7autXg=";
+  };
+
+  cargoHash = "sha256-IsTS6OZmGCWFIwl70HOa1f+dEiqriWbAKmvHJ4fSRYg=";
+
+  meta = {
+    description = "Lightweight daemon for Hyprland that bridges system events to desktop notifications";
+    homepage = "https://github.com/Vega-0b1/hypr-relay";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jcvega ];
+    mainProgram = "hypr-relay";
+    platforms = lib.platforms.linux;
+  };
+}
