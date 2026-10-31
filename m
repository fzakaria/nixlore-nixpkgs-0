From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bindery: init at 1.54.1
Date: Sat, 31 Oct 2026 04:34:04 +0000
Message-ID: <581268.patch.2d6333154a9c@nixpkgs.nixlore.dev>
In-Reply-To: <581268@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268/commits/2d6333154a9c513266a55b54baf398988572c4b0
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi:Qwen3.8-Flash-Yamz
---
 pkgs/by-name/bi/bindery/package.nix | 132 ++++++++++++++++++++++++++++
 1 file changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/bi/bindery/package.nix

diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
new file mode 100644
index 000000000000..c78ce403f7c4
--- /dev/null
+++ b/pkgs/by-name/bi/bindery/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+}:
+
+let
+  version = "1.54.1";
+
+  src = fetchFromGitHub {
+    owner = "vavallee";
+    repo = "bindery";
+    tag = "v${version}";
+    hash = "sha256-MeD9rhWC4d8GgfomKYZsYeny6V26VwJ8WQQeIhVTSt4=";
+  };
+
+  # Tests skipped by `checkFlags` below.
+  #
+  # The indexer tests register an indexer URL, which upstream validates with a
+  # real DNS lookup (its SSRF guard); the sandbox has no resolver, so they
+  # cannot pass offline.
+  skippedTests = [
+    "TestIndexerCRUD"
+    "TestIndexerUpdate_RequestBodyHandling"
+    "TestIndexerCreate_DuplicateURL"
+    "TestIndexerUpdate_WriteOnlyAPIKey"
+    "TestIndexerDailyQueryLimit_API"
+    "TestIndexerDailyQueryUsage_SurvivesASave"
+  ];
+
+  skipTestsRegex = "^(" + lib.concatStringsSep "|" skippedTests + ")$";
+
+  # React SPA embedded into the binary through internal/webui/embed.go.
+  # Upstream keeps the frontend in web/ and copies web/dist into
+  # internal/webui/dist before `go build` (see the Makefile).
+  webui = buildNpmPackage {
+    pname = "bindery-webui";
+    inherit src version;
+
+    sourceRoot = "${src.name}/web";
+
+    npmDepsHash = "sha256-nYRhl1cEFJxBjALWZx2/tG73dQjP6uibW1phngXuYLw=";
+    npmBuildScript = "build";
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r dist "$out"
+
+      runHook postInstall
+    '';
+  };
+in
+buildGoModule {
+  pname = "bindery";
+  inherit version src;
+
+  __structuredAttrs = true;
+
+  # Many tests start an httptest.Server, and the Darwin sandbox refuses to bind
+  # even an IPv6 loopback listener (`listen tcp6 [::1]:0: bind: operation not
+  # permitted`). Local networking is not needed to build, only to check.
+  __darwinAllowLocalNetworking = true;
+
+  vendorHash = "sha256-q6Nl4BhBzLRcQxDZ9WGVPTQ25zHtAZ5+7HkHeXRglAU=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # Upstream also ships cmd/telemetry-server and cmd/discord-stats; only
+  # cmd/bindery is the application.
+  subPackages = [ "cmd/bindery" ];
+
+  # Upstream release builds set CGO_ENABLED=0 (.goreleaser.yaml) and the SQLite
+  # driver is the pure-Go modernc.org/sqlite, so no C toolchain is needed.
+  env.CGO_ENABLED = "0";
+
+  # The tarball carries only internal/webui/dist/.gitkeep (dist contents are
+  # gitignored upstream), so drop it before unpacking the built SPA.
+  preBuild = ''
+    rm -rf internal/webui/dist
+    mkdir -p internal/webui/dist
+    cp -r ${webui}/. internal/webui/dist/
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  # Upstream pings api.getbindery.dev at startup and daily (see PRIVACY.md), and
+  # enables it for any version that looks like a release tag -- which ours does,
+  # since main.version is injected above. Opt out by default while leaving the
+  # user able to re-enable it, as done for gh, glab, cloud-nuke and riff.
+  postInstall = ''
+    wrapProgram $out/bin/bindery \
+      --set-default BINDERY_TELEMETRY_DISABLED true
+  '';
+
+  # `subPackages` keeps the built binaries to cmd/bindery, but the builder
+  # derives the test scope from it as well, while the meaningful tests live in
+  # internal/*. Unsetting it for the check phase lets the test phase cover the
+  # whole module. Dropping -trimpath keeps testdata resolvable from the source
+  # tree.
+  preCheck = ''
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+
+    unset subPackages
+  '';
+
+  # Handed to `go test` by buildGoModule, which also passes -vet=off and -p.
+  # The tests listed in `skippedTests` above cannot pass offline.
+  checkFlags = [ "-skip=${skipTestsRegex}" ];
+
+  passthru = {
+    inherit webui;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Automated ebook and audiobook manager for Usenet and torrents";
+    homepage = "https://github.com/vavallee/bindery";
+    changelog = "https://github.com/vavallee/bindery/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ twstagg ];
+    mainProgram = "bindery";
+    platforms = lib.platforms.unix;
+  };
+}
