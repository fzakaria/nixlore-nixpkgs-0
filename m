From: "pompydev" <hello@pompy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gits: init at 0.1.0
Date: Thu, 14 May 2026 07:33:53 +0000
Message-ID: <520033.patch.0fd91006502d@nixpkgs.nixlore.dev>
In-Reply-To: <520033@nixpkgs.nixlore.dev>
References: <520033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520033/commits/0fd91006502defa76d0a103e2f408d8c5db16e85
X-GitHub-Login: pompydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gits/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/gi/gits/package.nix

diff --git a/pkgs/by-name/gi/gits/package.nix b/pkgs/by-name/gi/gits/package.nix
new file mode 100644
index 000000000000..1d8be09ad6ea
--- /dev/null
+++ b/pkgs/by-name/gi/gits/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "gits";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "pompydev";
+    repo = "gits";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+mYqjq0P4sI7Ol5IpftCgxM4dKacw8Ohg2mkBHAKsbY=";
+  };
+
+  cargoHash = "sha256-J9OrpVhPbIIhDxXmqwfFO4UcnVLZq5/xMrX5dRaJtkQ=";
+
+  meta = {
+    description = "git stats as TUI";
+    homepage = "https://github.com/pompydev/gits";
+    license = with lib.licenses; [ agpl3Plus ];
+    maintainers = with lib.maintainers; [ pompydev ];
+    mainProgram = "gits";
+    platforms = lib.platforms.all;
+  };
+})
