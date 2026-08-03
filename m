From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sstorytime: init at 0-unstable-2026-08-12
Date: Mon, 03 Aug 2026 14:30:32 +0000
Message-ID: <548837.patch.61a85857c6f0@nixpkgs.nixlore.dev>
In-Reply-To: <548837@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837/commits/61a85857c6f0a432f693defbf81b6c0e60826e0e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port from ngipkgs (https://github.com/ngi-nix/projects/issues/1381).
Tracks markburgess/SSTorytime @ 9085a82 (includes -http/-https/-cert/-key).
examples output for N4L samples; SSTconfig under share/SSTconfig.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 pkgs/by-name/ss/sstorytime/package.nix | 138 +++++++++++++++++++++++++
 1 file changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/ss/sstorytime/package.nix

diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
new file mode 100644
index 000000000000..1a3a1c91b231
--- /dev/null
+++ b/pkgs/by-name/ss/sstorytime/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  postgresql,
+  postgresqlTestHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sstorytime";
+  version = "0-unstable-2026-08-12";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "markburgess";
+    repo = "SSTorytime";
+    rev = "9085a82bd2357e914d862879224bc9d807f7e049";
+    hash = "sha256-ZA3qN//bkCU+yl7uych8Pz7J4AbtlBwRxqV/d/GkEZg=";
+  };
+
+  vendorHash = "sha256-lei5IG02QYSigHmLArlE7huDFVGoVMkw8DTEQeJWFX0=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  excludedPackages = [
+    "API_EXAMPLE"
+    "demo_pocs"
+  ];
+
+  outputs = [
+    "out"
+    "examples"
+  ];
+
+  # Prefer installCheck so a cd into tests/ cannot clobber install.
+  # postgresqlTestHook only registers preCheck/postCheck hooks, so start/stop explicitly.
+  doCheck = false;
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    postgresql
+    postgresqlTestHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # Peer on the hook's Unix socket: role = build user. SUPERUSER for schema setup.
+  env = {
+    PGUSER = "nixbld";
+    PGDATABASE = "sstoryline";
+    postgresqlTestUserOptions = "LOGIN SUPERUSER";
+  };
+
+  postInstall = ''
+    # cmd/server installs as "server"; upstream Makefile calls it http_server.
+    mv $out/bin/server $out/bin/http_server
+
+    mkdir -p $examples/share
+    cp -a examples $examples/share/
+    install -Dm644 SSTconfig/* -t $out/share/SSTconfig
+  '';
+
+  postFixup = ''
+    for bin in $out/bin/*; do
+      wrapProgram "$bin" \
+        --set-default SST_CONFIG_PATH "$out/share/SSTconfig"
+    done
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    postgresqlStart
+    export POSTGRESQL_URI="postgresql://$PGUSER@/$PGDATABASE?host=$PGHOST"
+
+    failed=0
+    bin=$out/bin/N4L
+
+    for f in tests/pass_*.in; do
+      if "$bin" -adj=all "$f" >/dev/null; then
+        echo "ok $f"
+      else
+        echo "FAIL $f"
+        failed=1
+      fi
+    done
+
+    for f in tests/fail_*.in; do
+      if "$bin" "$f" >/dev/null 2>&1; then
+        echo "FAIL $f (expected non-zero exit)"
+        failed=1
+      else
+        echo "ok $f"
+      fi
+    done
+
+    if "$bin" -u examples/doors.n4l >/dev/null; then
+      echo "ok N4L -u doors.n4l"
+    else
+      echo "FAIL N4L -u doors.n4l"
+      failed=1
+    fi
+
+    postgresqlStop
+
+    if [ "$failed" -ne 0 ]; then
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) sstorytime; };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+  };
+
+  meta = {
+    description = "Unified graph process for mapping knowledge";
+    homepage = "https://github.com/markburgess/SSTorytime";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.ngi ];
+    maintainers = [ lib.maintainers.lucasew ];
+    mainProgram = "N4L";
+  };
+})
