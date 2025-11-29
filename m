From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bumper: init at 0.2.2
Date: Sat, 29 Nov 2025 06:53:34 +0000
Message-ID: <466174.patch.29605b506248@nixpkgs.nixlore.dev>
In-Reply-To: <466174@nixpkgs.nixlore.dev>
References: <466174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466174/commits/29605b506248f8ce8c5cf7fc397152fbf7f5c6e3
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumper is a self-hosted ecovacs server for local Ecovacs Vacuum Cleaner
control.

Signed-off-by: Ananth Bhaskararaman <antsub@gmail.com>
---
 pkgs/by-name/bu/bumper/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/bu/bumper/package.nix

diff --git a/pkgs/by-name/bu/bumper/package.nix b/pkgs/by-name/bu/bumper/package.nix
new file mode 100644
index 000000000000..5faeb6132e6d
--- /dev/null
+++ b/pkgs/by-name/bu/bumper/package.nix
@@ -0,0 +1,47 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "bumper";
+  version = "0.2.2";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "mvladislav";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-gLTK1ZYMSZsq7iSCo1cz/bfKI8s6qcW+4JjwANomNxI=";
+  };
+
+  build-systemd = with python3Packages; [ uv-build ];
+
+  dependencies = with python3Packages; [
+    aiodns
+    aiofiles
+    aiohttp-jinja2
+    aiohttp
+    aiomqtt
+    amqtt
+    cachetools
+    coloredlogs
+    cryptography
+    defusedxml
+    jinja2
+    passlib
+    pyjwt
+    tinydb
+    validators
+    websockets
+  ];
+
+  meta = {
+    description = "A standalone and self-hosted implementation of the central server used by Ecovacs vacuum robots.";
+    homepage = "https://mvladislav.github.io/bumper";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ananthb ];
+    mainProgram = "bumper";
+  };
+}
