From: "Tomas Rivera" <137088692+Totorile1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sbb-tui: init at 1.13.4
Date: Sun, 19 Apr 2026 20:01:30 +0000
Message-ID: <511543.patch.00d7c48d1352@nixpkgs.nixlore.dev>
In-Reply-To: <511543@nixpkgs.nixlore.dev>
References: <511543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511543/commits/00d7c48d1352b79618ffa18ef0f3c93e1319c518
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  8 +++---
 pkgs/by-name/sb/sbb-tui/package.nix | 38 +++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/sb/sbb-tui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a7467dce13af..0aa6eb30846a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27724,10 +27724,10 @@
     name = "Tomas Kala";
   };
   tomasrivera = {
-      email = "tomas.riveral@icloud.com";
-      github = "tomasriveral";
-      githubId = 137088692;
-      name = "Tomás Rivera";
+    email = "tomas.riveral@icloud.com";
+    github = "tomasriveral";
+    githubId = 137088692;
+    name = "Tomás Rivera";
   };
   tomberek = {
     email = "tomberek@gmail.com";
diff --git a/pkgs/by-name/sb/sbb-tui/package.nix b/pkgs/by-name/sb/sbb-tui/package.nix
new file mode 100644
index 000000000000..0af6b4285d23
--- /dev/null
+++ b/pkgs/by-name/sb/sbb-tui/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "sbb-tui";
+  version = "1.13.4";
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "Necrom4";
+    repo = "sbb-tui";
+    rev = "v${version}";
+    sha256 = "sha256-JLjAhs5UbqgNYqpA3cDucrAS6ell+0JiDJNf7G33Nhs=";
+  };
+
+  vendorHash = "sha256-K4DOu3rfSlKAa5JNKCzWWpnWZlXXxtN5Po7p1Spqe1w=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "TUI client for Switzerland's public transport timetables, inspired by SBB/CFF/FFS app";
+    homepage = "https://github.com/Necrom4/sbb-tui";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ tomasrivera ];
+    mainProgram = "sbb-tui";
+  };
+}
