From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinchflat-ngx: init at 2026.10.15
Date: Sun, 11 Oct 2026 23:18:21 +0000
Message-ID: <573009.patch.2a20171d212a@nixpkgs.nixlore.dev>
In-Reply-To: <573009@nixpkgs.nixlore.dev>
References: <573009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573009/commits/2a20171d212aa83143f39ed47df9548f9044daa8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/TheBadFella/Pinchflat-NGX/releases/tag/2026.10.15
---
 pkgs/by-name/pi/pinchflat-ngx/package.nix | 89 +++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinchflat-ngx/package.nix

diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
new file mode 100644
index 000000000000..e4860889e0cc
--- /dev/null
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -0,0 +1,89 @@
+{
+  apprise,
+  beamPackages,
+  esbuild,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  fixup-yarn-lock,
+  lib,
+  nix-update-script,
+  nodejs,
+  sqlite,
+  tailwindcss_4,
+  yarn,
+  yt-dlp,
+}:
+beamPackages.mixRelease rec {
+  pname = "pinchflat-ngx";
+  version = "2026.10.15";
+
+  src = fetchFromGitHub {
+    owner = "TheBadFella";
+    repo = "Pinchflat-NGX";
+    tag = version;
+    hash = "sha256-a6Clfi1jib7nCGRjhDXSPIQFF6n7NAOJtQxsr2WHszQ=";
+  };
+
+  # force compile exqlite using our version
+  env = {
+    EXQLITE_USE_SYSTEM = "1";
+    EXQLITE_SYSTEM_CFLAGS = "-I${sqlite.dev}/include";
+    EXQLITE_SYSTEM_LDFLAGS = "-L${sqlite.out}/lib -lsqlite3";
+  };
+
+  mixFodDeps = beamPackages.fetchMixDeps {
+    pname = "mix-deps-${pname}";
+    inherit src version;
+    hash = "sha256-LHUCZkC9ELiVKJvyhwmnEKcmMOmnfG81k5v+q36rN1Q=";
+  };
+  removeCookie = false;
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${src}/assets/yarn.lock";
+    hash = "sha256-m842N1+CcCw8mgyH+zZdIcyAr4tcCrKFwTJwmfHHOyw=";
+  };
+
+  nativeBuildInputs = [
+    fixup-yarn-lock
+    yarn
+  ];
+  buildInputs = [ nodejs ];
+
+  postPatch = ''
+    substituteInPlace config/config.exs --replace-fail 'config :esbuild,' 'config :esbuild, path: "${lib.getExe esbuild}",'
+    substituteInPlace config/config.exs --replace-fail 'config :tailwind,' 'config :tailwind, path: "${lib.getExe tailwindcss_4}",'
+  '';
+
+  postBuild = ''
+    export HOME=$PWD
+    fixup-yarn-lock ~/assets/yarn.lock
+    yarn --cwd assets config --offline set yarn-offline-mirror $yarnOfflineCache
+    yarn --cwd assets install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
+    patchShebangs ~/assets/node_modules
+
+    mix do deps.loadpaths --no-deps-check, tailwind default --minify + esbuild default --minify + phx.digest
+  '';
+  postInstall = ''
+    wrapProgram $out/bin/pinchflat --prefix PATH : ${
+      lib.makeBinPath [
+        apprise
+        yt-dlp
+      ]
+    }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Enhanced, self-hosted YouTube media manager built on Pinchflat with Material 3 AMOLED UI, PostgreSQL support, OIDC SSO, and disk staging";
+    homepage = "https://github.com/TheBadFella/Pinchflat-NGX";
+    changelog = "https://github.com/TheBadFella/Pinchflat-NGX/releases/tag/${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      adamcstephens
+      charludo
+    ];
+    platforms = beamPackages.erlang.meta.platforms;
+    mainProgram = "pinchflat";
+  };
+}
