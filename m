From: "Mugahed Izzeldin" <mugahedman@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pomo: init at 1.2.1
Date: Fri, 27 Mar 2026 19:18:35 +0000
Message-ID: <504204.patch.2a0dfed7ea48@nixpkgs.nixlore.dev>
In-Reply-To: <504204@nixpkgs.nixlore.dev>
References: <504204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504204/commits/2a0dfed7ea480f3914b72070fcddb178d21d3cf5
X-GitHub-Login: mugaizzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A TUI Pomodoro with history, written in Go
---
 pkgs/by-name/po/pomo/package.nix | 34 ++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/po/pomo/package.nix

diff --git a/pkgs/by-name/po/pomo/package.nix b/pkgs/by-name/po/pomo/package.nix
new file mode 100644
index 000000000000..6f196633f513
--- /dev/null
+++ b/pkgs/by-name/po/pomo/package.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+,
+}:
+
+buildGoModule rec {
+  pname = "pomo";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "Bahaaio";
+    repo = "pomo";
+    rev = "v${version}";
+    hash = "sha256-gQ7bHQGaQPujpOwVdcwKgiYQjUECi/Pjt5LKwa1v1J8="; # fill in
+  };
+
+  vendorHash = "sha256-kbTYq4Xc86bcmNMhInq1rwYTbGRmu2TEXT2e7bqT5YY="; # fill in from `nix-build -A pomo`
+
+  # tests are fast; keep them unless they fail in CI
+  # doCheck = false;
+
+  meta = with lib; {
+    description = "Customizable TUI Pomodoro timer with ASCII art, progress bar, notifications, and stats";
+    homepage = "https://github.com/Bahaaio/pomo";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      bahaaio
+      mugaizzo
+    ];
+    mainProgram = "pomo";
+    # platforms = platforms.unix;
+  };
+}
