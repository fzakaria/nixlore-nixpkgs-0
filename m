From: "Lukas" <37246258+1H0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abfahrt: init at 0.2.0
Date: Sun, 01 Feb 2026 09:45:08 +0000
Message-ID: <485881.patch.98d6b26e00c2@nixpkgs.nixlore.dev>
In-Reply-To: <485881@nixpkgs.nixlore.dev>
References: <485881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485881/commits/98d6b26e00c22dcc2186d93a857643f85c9078af
X-GitHub-Login: 1H0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abfahrt/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ab/abfahrt/package.nix

diff --git a/pkgs/by-name/ab/abfahrt/package.nix b/pkgs/by-name/ab/abfahrt/package.nix
new file mode 100644
index 000000000000..bae6ef54d911
--- /dev/null
+++ b/pkgs/by-name/ab/abfahrt/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchgit,
+}:
+
+buildGoModule rec {
+  pname = "abfahrt";
+  version = "0.2.0";
+
+  src = fetchgit {
+    url = "https://codeberg.org/1H0/abfahrt";
+    rev = "v${version}";
+    hash = "sha256-l3sKPVJtDXJjE4Ynfzt2e2WoYL3pl2Mrr6WyVsTlTJs=";
+  };
+
+  vendorHash = null;
+  ldflags = [
+    "-X 'main.version=${version}'"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  meta = {
+    description = "A simple command line timetable for swiss public transport";
+    homepage = "https://codeberg.org/1H0/abfahrt";
+    license = lib.licenses.mit;
+    mainProgram = "abfahrt";
+    maintainers = with lib.maintainers; [ lks ];
+  };
+}
