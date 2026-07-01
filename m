From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gopodder: init at 1.2.1
Date: Wed, 01 Jul 2026 22:28:22 +0000
Message-ID: <537604.patch.7ef3c6fc49bc@nixpkgs.nixlore.dev>
In-Reply-To: <537604@nixpkgs.nixlore.dev>
References: <537604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537604/commits/7ef3c6fc49bc76b46ebc38d89318c1da864be210
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/go/gopodder/package.nix

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
new file mode 100644
index 000000000000..e5d89fa8d42c
--- /dev/null
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gopodder";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "cbrgm";
+    repo = "gopodder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o/iQnr8WLArecRyMttCluuEYwKirKsOJyj5a7tdulVo=";
+  };
+
+  vendorHash = "sha256-iG2IUfBVLQ7P0W4HOiGShVyD4mGUQ0dfGjG4XIYVtWU=";
+
+  meta = {
+    description = "A self-hostable podcast synchronization server compatible with the gPodder API";
+    homepage = "https://github.com/cbrgm/gopodder";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nielmin ];
+    mainProgram = "gopodder";
+  };
+})
