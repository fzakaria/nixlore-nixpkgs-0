From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtcat: init at 0.1.3
Date: Wed, 15 Apr 2026 09:13:00 +0000
Message-ID: <510235.patch.b624be342e7a@nixpkgs.nixlore.dev>
In-Reply-To: <510235@nixpkgs.nixlore.dev>
References: <510235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510235/commits/b624be342e7a355183b3448e8068704d27828a47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebTransport CLI

https://github.com/pervrosen/wtcat
---
 pkgs/by-name/wt/wtcat/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/wt/wtcat/package.nix

diff --git a/pkgs/by-name/wt/wtcat/package.nix b/pkgs/by-name/wt/wtcat/package.nix
new file mode 100644
index 000000000000..75f045d43e55
--- /dev/null
+++ b/pkgs/by-name/wt/wtcat/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchpatch2,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wtcat";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "pervrosen";
+    repo = "wtcat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jmI5XA8DfsLOKbxsfCE3jSYXP9e2m5Ax4pUYCBDprKw=";
+  };
+
+  cargoPatches = [
+    # https://github.com/pervrosen/wtcat/pull/1
+    (fetchpatch2 {
+      url = "https://github.com/pervrosen/wtcat/commit/b7e2d319147842dfe7246a512a7a2a6aade6d192.patch";
+      hash = "sha256-5XFKgL7+xSs3entwEJMpaa3EgQefPAmkHs5zGDBFasM=";
+    })
+  ];
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  cargoHash = "sha256-DNy1Hz0g0HKDdnXjiLSmDGKaI6sONaxkNXy/zoXErlk=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "WebTransport CLI";
+    homepage = "https://github.com/pervrosen/wtcat";
+    changelog = "https://github.com/pervrosen/wtcat/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "wtcat";
+  };
+})
