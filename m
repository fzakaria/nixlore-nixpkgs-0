From: "Jack Wines" <jack@winesj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agru: init at 0.1.19
Date: Sat, 21 Feb 2026 23:21:27 +0000
Message-ID: <492883.patch.19098fd03d2d@nixpkgs.nixlore.dev>
In-Reply-To: <492883@nixpkgs.nixlore.dev>
References: <492883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492883/commits/19098fd03d2d23dc65047327d10fc812ac8c4c51
X-GitHub-Login: jack-wines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/ag/agru/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ag/agru/package.nix

diff --git a/pkgs/by-name/ag/agru/package.nix b/pkgs/by-name/ag/agru/package.nix
new file mode 100644
index 000000000000..0ad875f48644
--- /dev/null
+++ b/pkgs/by-name/ag/agru/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "agru";
+  version = "0.1.19";
+
+  src = fetchFromGitHub {
+    owner = "etkecc";
+    repo = "agru";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-K48f4wDGH7SYy69CYsTjM0WnwUxzWctV1NFR8IB/bYY=";
+  };
+
+  vendorHash = null;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Faster ansible-galaxy substitute";
+    homepage = "github.com/etkecc/";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ jackoe ];
+    mainProgram = "agru";
+  };
+})
