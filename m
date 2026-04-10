From: "Hunter Wilkins" <hunter.wilkins2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] metube: init at 2026.04.09
Date: Fri, 10 Apr 2026 22:39:41 +0000
Message-ID: <508774.patch.e3b56faea4ef@nixpkgs.nixlore.dev>
In-Reply-To: <508774@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774/commits/e3b56faea4efaa37984982b1c873d5c648ed1fae
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added passthru test
---
 pkgs/by-name/me/metube/package.nix | 136 +++++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/me/metube/package.nix

diff --git a/pkgs/by-name/me/metube/package.nix b/pkgs/by-name/me/metube/package.nix
new file mode 100644
index 000000000000..aae899c36602
--- /dev/null
+++ b/pkgs/by-name/me/metube/package.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  stdenvNoCC,
+  fetchPnpmDeps,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_10,
+  ffmpeg-full,
+  aria2,
+  curl,
+  unzip,
+  nixosTests,
+}:
+let
+  pname = "metube";
+  version = "2026.04.09";
+
+  src = fetchFromGitHub {
+    owner = "alexta69";
+    repo = "metube";
+    tag = version;
+    hash = "sha256-v4O6IBjB4C1MF+amWLdFL8ZEtx318HmTaL+rirgTbtI=";
+  };
+
+  metube-ui = stdenvNoCC.mkDerivation {
+    pname = "${pname}-ui";
+    inherit src version;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      nodejs
+      pnpmConfigHook
+      pnpm_10
+    ];
+
+    sourceRoot = "${src.name}/ui";
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (metube-ui)
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      pnpm = pnpm_10;
+      fetcherVersion = 3;
+      hash = "sha256-5cNctxndShhDYCM2sfYK3rqxGOwil1mrw1eDcN8AXAI=";
+    };
+
+    postBuild = ''
+      pnpm run build
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/dist
+      cp -r dist/metube $out/dist
+      runHook postInstall
+    '';
+  };
+in
+python3Packages.buildPythonApplication {
+  inherit pname src version;
+  __structuredAttrs = true;
+
+  pyproject = true;
+  build-system = [ python3Packages.uv-build ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    python-socketio
+    yt-dlp
+    mutagen
+    curl-cffi
+    watchfiles
+  ];
+
+  postPatch = ''
+    touch app/__init__.py
+    substituteInPlace app/main.py --replace-fail "if __name__ == '__main__':" "def main():"
+    find app -name "*.py" -print0 | while IFS= read -r -d "" file; do
+      substituteInPlace "$file" \
+        --replace "from ytdl import" "from .ytdl import" \
+        --replace "from dl_formats import" "from .dl_formats import" \
+        --replace "from state_store import" "from .state_store import" \
+        --replace "from subscriptions import" "from .subscriptions import"
+    done
+
+    cat >> pyproject.toml << EOF
+    [project.scripts]
+    metube = "app.main:main"
+
+    [build-system]
+    requires = ["uv_build"]
+    build-backend = "uv_build"
+
+    [tool.uv.build-backend]
+    module-root = "."
+    module-name = "app"
+    EOF
+  '';
+
+  postFixup = ''
+    mkdir -p $out/share/ui
+    cp -r ${metube-ui}/dist $out/share/ui
+  '';
+
+  makeWrapperArgs = [
+    "--set"
+    "BASE_DIR"
+    "${placeholder "out"}/share"
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [
+      ffmpeg-full
+      aria2
+      curl
+      unzip
+    ]}"
+  ];
+
+  passthru.tests.metube = nixosTests.metube;
+
+  meta = {
+    description = "Self-hosted video downloader for YouTube and other sites";
+    license = lib.licenses.agpl3Only;
+    homepage = "https://github.com/alexta69/metube";
+    changelog = "https://github.com/alexta69/metube/releases/tag/${version}";
+    maintainers = with lib.maintainers; [ hunterwilkins2 ];
+    mainProgram = "metube";
+    platforms = with lib.platforms; darwin ++ linux;
+  };
+}
