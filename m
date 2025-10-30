From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haraka: init at 3.1.1
Date: Thu, 30 Oct 2025 16:34:31 +0000
Message-ID: <457035.patch.877acc8cb6e5@nixpkgs.nixlore.dev>
In-Reply-To: <457035@nixpkgs.nixlore.dev>
References: <457035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457035/commits/877acc8cb6e54f1ff5a4735e43bea35e2fc9d403
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Haraka](https://haraka.github.io/) is a nodejs SMTP server with a
plugin architecture.

Note that this also has quite some plug-ins, which are not included yet
in this PR.

Signed-off-by: cinereal <cinereal@riseup.net>

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/ha/haraka/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ha/haraka/package.nix

diff --git a/pkgs/by-name/ha/haraka/package.nix b/pkgs/by-name/ha/haraka/package.nix
new file mode 100644
index 000000000000..e806e94643e3
--- /dev/null
+++ b/pkgs/by-name/ha/haraka/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  python3,
+}:
+
+buildNpmPackage rec {
+  pname = "haraka";
+  version = "3.1.1-unstable-2025-10-27";
+
+  src = fetchFromGitHub {
+    owner = "haraka";
+    repo = "Haraka";
+    # `release` branch has lock files, tagged revisions don't
+    rev = "d20509f060127a9428737583d8ed2ceffc8df928";
+    hash = "sha256-6hkmnOulDZpHk63t0btH7eN9jomToEmMu0vINdbiPBI=";
+  };
+
+  npmDepsHash = "sha256-wpkFXWAGnEnZ/fkNUDD5e+/SaNzdSNPi6eNELKe/AKs=";
+
+  dontNpmBuild = true;
+
+  nativeBuildInputs = [
+    python3
+  ];
+
+  meta = {
+    changelog = "https://github.com/haraka/Haraka/blob/${src.rev}/Changes.md";
+    description = "Fast, highly extensible, and event driven SMTP server";
+    homepage = "https://haraka.github.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kiara ];
+  };
+}
