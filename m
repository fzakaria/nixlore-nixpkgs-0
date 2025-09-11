From: "leha44581" <leha55481@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] audiomatch: init at 0.2.2
Date: Thu, 11 Sep 2025 14:21:16 +0000
Message-ID: <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
In-Reply-To: <442049@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049/commits/87363e629ba411a91df8eb9171de6865fd2773a1
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eman Resu <78693624+quatquatt@users.noreply.github.com>
Co-authored-by: Notarin Steele <424c414e4b@gmail.com>
Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 pkgs/by-name/au/audiomatch/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/au/audiomatch/package.nix

diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
new file mode 100644
index 000000000000..a813bc814fa5
--- /dev/null
+++ b/pkgs/by-name/au/audiomatch/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  chromaprint,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonPackage rec {
+  version = "0.2.2";
+  pname = "audiomatch";
+  pyproject = true;
+  src = fetchFromGitHub {
+    owner = "unmade";
+    repo = "audiomatch";
+    tag = version;
+    hash = "sha256-I7gTP2lwg4EDNmI+tVmI721/nEDShb7q21tD9tRbskY=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+     --replace-fail 'poetry>=0.12,<1.0' "poetry-core" \
+     --replace-fail 'poetry.masonry.api' 'poetry.core.masonry.api'
+
+    substituteInPlace src/audiomatch/fingerprints.py \
+     --replace-fail 'fpcalc' '${lib.getExe chromaprint}'
+  '';
+
+  build-system = [
+    python3Packages.poetry-core
+    python3Packages.distutils
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/unmade/audiomatch";
+    description = "A small command-line tool to find similar audio files";
+    changelog = "https://github.com/unmade/audiomatch/releases/tag/${version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    mainProgram = "audiomatch";
+    maintainers = with lib.maintainers; [ leha44581 ];
+  };
+}
