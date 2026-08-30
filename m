From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] elk: init at 1.0.1
Date: Sun, 30 Aug 2026 10:52:14 +0000
Message-ID: <557977.patch.4bcfb1f0eda4@nixpkgs.nixlore.dev>
In-Reply-To: <557977@nixpkgs.nixlore.dev>
References: <557977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557977/commits/4bcfb1f0eda40a53be541b73fa2497967aa2cd5a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../el/elk/fix-unhandled-instance-fetch.patch | 11 +++
 pkgs/by-name/el/elk/package.nix               | 99 +++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/el/elk/fix-unhandled-instance-fetch.patch
 create mode 100644 pkgs/by-name/el/elk/package.nix

diff --git a/pkgs/by-name/el/elk/fix-unhandled-instance-fetch.patch b/pkgs/by-name/el/elk/fix-unhandled-instance-fetch.patch
new file mode 100644
index 000000000000..d8c5bd60810a
--- /dev/null
+++ b/pkgs/by-name/el/elk/fix-unhandled-instance-fetch.patch
@@ -0,0 +1,11 @@
+--- a/app/composables/masto/masto.ts
++++ b/app/composables/masto/masto.ts
+@@ -76,7 +76,7 @@
+       masto.streamingClient.value = createStreamingClient(newInstance.configuration.urls.streaming)
+ 
+     instanceStorage.value[server] = newInstance
+-  })
++  }).catch(noop)
+ 
+   return instance
+ }
\ No newline at end of file
diff --git a/pkgs/by-name/el/elk/package.nix b/pkgs/by-name/el/elk/package.nix
new file mode 100644
index 000000000000..7d4d8bbd15cd
--- /dev/null
+++ b/pkgs/by-name/el/elk/package.nix
@@ -0,0 +1,99 @@
+{
+  fetchFromGitHub,
+  nix-update-script,
+  lib,
+  nodejs,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  stdenvNoCC,
+  pnpmBuildHook,
+  makeWrapper,
+}:
+let
+  pnpm = pnpm_11;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "elk";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "elk-zone";
+    repo = "elk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QKylYdJ23QRIqvHtWObJLl05nkSpku+HravvAoAqs7I=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # The background instance refetch after login is not error handled, which
+  # makes the test suite fail without network access.
+  patches = [ ./fix-unhandled-instance-fetch.patch ];
+
+  postPatch = ''
+    substituteInPlace pnpm-workspace.yaml --replace-fail \
+      "verifyDepsBeforeRun: install" \
+      "verifyDepsBeforeRun: false"
+  '';
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmBuildHook
+    pnpmConfigHook
+    pnpm
+    makeWrapper
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    fetcherVersion = 4;
+    hash = "sha256-+5hbR1nBInUKTalF7ZHMqPfi/etplR5aNsEE/a/ZASs=";
+  };
+
+  env.NUXT_TELEMETRY_DISABLED = "1";
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    # Runs the 'test:unit:ci' script, which does not need network access.
+    pnpm run test:unit:ci
+
+    runHook postCheck
+  '';
+
+  preBuild = ''
+    pnpm run prepare
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/elk
+    cp -r .output/* $out/share/elk/
+
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe nodejs} $out/bin/elk \
+      --add-flags "$out/share/elk/server/index.mjs"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nimble Mastodon web client";
+    homepage = "https://github.com/elk-zone/elk";
+    changelog = "https://github.com/elk-zone/elk/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.onny ];
+    mainProgram = "elk";
+    platforms = lib.platforms.linux;
+  };
+})
