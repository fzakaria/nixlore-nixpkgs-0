From: "colepearson27" <colepearson27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmines: init at 1.0.2
Date: Thu, 20 Aug 2026 19:31:27 +0000
Message-ID: <554797.patch.d037b47602f0@nixpkgs.nixlore.dev>
In-Reply-To: <554797@nixpkgs.nixlore.dev>
References: <554797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554797/commits/d037b47602f05cda37923fa405ff65de8cfdde11
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmines/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/tm/tmines/package.nix

diff --git a/pkgs/by-name/tm/tmines/package.nix b/pkgs/by-name/tm/tmines/package.nix
new file mode 100644
index 000000000000..358b26c8b0c2
--- /dev/null
+++ b/pkgs/by-name/tm/tmines/package.nix
@@ -0,0 +1,30 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tmines";
+  version = "1.0.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "colepearson27";
+    repo = "tmines";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u1cP7akKt0YQZKGHZlwsvXGgQ2TLLMnsWuRKSNY086U=";
+  };
+
+  vendorHash = "sha256-gEu57cKAPJRfzbx6tI7BycazzpgP3VIpr+B9nbZhIu8=";
+
+  meta = {
+    description = "Simple terminal based minesweeper project.";
+    homepage = "github.com/colepearson27/tmines";
+    maintainers = with lib.maintainers; [ colepearson27 ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
