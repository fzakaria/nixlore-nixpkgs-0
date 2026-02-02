From: "Timo Schirmer" <timo.schirmerstein@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pelican-wings: init at 1.0.0-beta22
Date: Mon, 02 Feb 2026 22:02:42 +0000
Message-ID: <486390.patch.bc2c4af678dd@nixpkgs.nixlore.dev>
In-Reply-To: <486390@nixpkgs.nixlore.dev>
References: <486390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486390/commits/bc2c4af678dd807cba2ca33d8225303aa908e2e1
X-GitHub-Login: timoschirmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelican-wings/package.nix | 29 +++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pe/pelican-wings/package.nix

diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
new file mode 100644
index 000000000000..e72e8bb4652f
--- /dev/null
+++ b/pkgs/by-name/pe/pelican-wings/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "pelican-wings";
+  version = "1.0.0-beta22";
+
+  src = fetchFromGitHub {
+    owner = "pelican-dev";
+    repo = "wings";
+    rev = "v${version}";
+    hash = "sha256-CVH3oiqDa/kLEstvLwO45/jetKI/V1wlrXK1C+CVzgs=";
+  };
+
+  vendorHash = "sha256-Nkz9qz8rh+1dO9lGrTLLO0mOXLtcQmxi1R1jGxWiKic=";
+
+  meta = {
+    description = "Wings is Pelican's server control plane, built for the rapidly changing gaming industry and designed to be highly performant and secure.";
+    homepage = "https://github.com/pelican-dev/wings";
+    changelog = "https://github.com/pelican-dev/wings/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ timoschirmer ];
+    mainProgram = "wings";
+  };
+}
