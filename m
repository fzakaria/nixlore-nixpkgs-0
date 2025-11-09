From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pygpoabuse: init at 0-unstable-2025-11-09
Date: Sun, 09 Nov 2025 15:56:29 +0000
Message-ID: <460088.patch.179c5fff05ae@nixpkgs.nixlore.dev>
In-Reply-To: <460088@nixpkgs.nixlore.dev>
References: <460088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460088/commits/179c5fff05aea1f3976524de71b8f726c6c2aa9e
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pygpoabuse/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/py/pygpoabuse/package.nix

diff --git a/pkgs/by-name/py/pygpoabuse/package.nix b/pkgs/by-name/py/pygpoabuse/package.nix
new file mode 100644
index 000000000000..33c0d8ea353c
--- /dev/null
+++ b/pkgs/by-name/py/pygpoabuse/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "pygpoabuse";
+  version = "0-unstable-2025-11-09";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Hackndo";
+    repo = "pyGPOAbuse";
+    rev = "324a3c3075a7a6a5364b3cb8b3d2e0b755be9c76";
+    hash = "sha256-DNdKKxE8UACZ5oEZ2iKuNvFrmpz+RCTYI0O5pCa5jIU=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    impacket
+    msldap
+  ];
+
+  postInstall = ''
+    mv $out/bin/pygpoabuse{.py,}
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
+
+  meta = {
+    description = "Partial python implementation of SharpGPOAbuse";
+    homepage = "https://github.com/Hackndo/pyGPOAbuse";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ letgamer ];
+    mainProgram = "pygpoabuse";
+  };
+}
