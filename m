From: "Norbert Wnuk" <norbert.wnuk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gh-token: init at 2.0.7
Date: Sat, 14 Feb 2026 19:23:57 +0000
Message-ID: <490481.patch.d138280c1eaf@nixpkgs.nixlore.dev>
In-Reply-To: <490481@nixpkgs.nixlore.dev>
References: <490481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490481/commits/d138280c1eaff1e137ebe30a01bfd66fe9b6fc6e
X-GitHub-Login: norbertwnuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-token/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-token/package.nix

diff --git a/pkgs/by-name/gh/gh-token/package.nix b/pkgs/by-name/gh/gh-token/package.nix
new file mode 100644
index 000000000000..b87049a4951f
--- /dev/null
+++ b/pkgs/by-name/gh/gh-token/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gh-token";
+  version = "2.0.7";
+
+  src = fetchFromGitHub {
+    owner = "Link-";
+    repo = "gh-token";
+    rev = "v${version}";
+    hash = "sha256-ufpQQgXaL28lPPLotZZneJPWWAy80Jd6hNeKX81aa98=";
+  };
+
+  vendorHash = "sha256-gUPNHSeI8B5hwnIo7gwGo5aP4j7rzgveZIksyNe65jM=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Manage installation access tokens for GitHub apps from your terminal";
+    homepage = "https://github.com/Link-/gh-token";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ norbertwnuk ];
+    mainProgram = "gh-token";
+  };
+}
