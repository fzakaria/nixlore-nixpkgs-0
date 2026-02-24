From: "meowking" <mr.meowking@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sql-tap: init at 0.2.3
Date: Tue, 24 Feb 2026 13:42:57 +0000
Message-ID: <493666.patch.4bd42fcc9806@nixpkgs.nixlore.dev>
In-Reply-To: <493666@nixpkgs.nixlore.dev>
References: <493666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493666/commits/4bd42fcc9806f9a10935326e7f1743341102fa1b
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sql-tap/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sq/sql-tap/package.nix

diff --git a/pkgs/by-name/sq/sql-tap/package.nix b/pkgs/by-name/sq/sql-tap/package.nix
new file mode 100644
index 000000000000..97d51f41edca
--- /dev/null
+++ b/pkgs/by-name/sq/sql-tap/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sql-tap";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "mickamy";
+    repo = "sql-tap";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-FVCpkOHoLMNr9IfJ9hjGEANDM2trzlDHqjwIgtnmB+0=";
+  };
+
+  vendorHash = "sha256-zf3NxbxX8X2/ZHBDjbp+cPOviODLTTDrY1LW//3lSDk=";
+
+  subPackages = [
+    "."
+    "cmd/sql-tapd"
+  ];
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Watch SQL traffic in real-time with a TUI";
+    homepage = "https://github.com/mickamy/sql-tap";
+    changelog = "https://github.com/mickamy/sql-tap/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Ziqi-Yang ];
+    mainProgram = "sql-tap";
+  };
+})
