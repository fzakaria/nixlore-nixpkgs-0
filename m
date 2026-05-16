From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.smp: pin pyproject.toml version
Date: Sat, 16 May 2026 02:22:44 +0000
Message-ID: <520696.patch.b5cb6b27f202@nixpkgs.nixlore.dev>
In-Reply-To: <520696@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696/commits/b5cb6b27f202fc417f9fe78e09af45621816a53c
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses `poetry-version-plugin` with `source = "git-tag"` to derive
the version. Tarball builds have no git tree, so the version falls back
to `"0"`, which breaks downstream version-pin checks (smpclient required
a `pythonRelaxDeps = [ "smp" ]` workaround). Substitute the version in
`pyproject.toml` instead.

Assisted-by: Claude Code (claude-opus-4-7)
---
 pkgs/development/python-modules/smp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/smp/default.nix b/pkgs/development/python-modules/smp/default.nix
index 8ccfdc865738..cdae250e0a2a 100644
--- a/pkgs/development/python-modules/smp/default.nix
+++ b/pkgs/development/python-modules/smp/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-dATsVGG0b5SBZh7R7NT1deJFDRYi7BwtWzT7/QPjkJw=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0"' 'version = "${version}"'
+  '';
+
   build-system = [
     poetry-core
   ];
