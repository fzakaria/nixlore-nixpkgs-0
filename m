From: "Artur Sannikov" <40318410+artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typr: init at 1.0.1.20
Date: Fri, 19 Sep 2025 10:39:04 +0000
Message-ID: <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
In-Reply-To: <444295@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295/commits/1981a619ae761a7b8b689cde90d451c14e3f0d5f
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/ty/typr/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

fix: remove installPhase

tests are absent in tests directory upstream

Update pkgs/by-name/ty/typr/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ty/typr/package.nix

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>

fix packaging

Update pkgs/by-name/ty/typr/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

Update pkgs/by-name/ty/typr/package.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

chore: version 1.0.1.20 -> 1.0.1.21

chore: remove pkgs/by-name/ty/typr/pyproject.patch

Update pkgs/by-name/ty/typr/package.nix

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>

fix: remove unused python attribute
---
 pkgs/by-name/ty/typr/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ty/typr/package.nix

diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
new file mode 100644
index 000000000000..5cefd1e1be40
--- /dev/null
+++ b/pkgs/by-name/ty/typr/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "typr";
+  version = "1.0.1.21";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DriftingOtter";
+    repo = "Typr";
+    tag = version;
+    hash = "sha256-49e5tnX/vea3xLJP62Sj2gCdjbfsulIU48X/AR/3IBI=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [ rich ];
+
+  doCheck = false; # absent
+
+  meta = {
+    homepage = "https://github.com/DriftingOtter/Typr";
+    description = "Your Personal Typing Tutor";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ artur-sannikov ];
+    mainProgram = "typr";
+  };
+}
