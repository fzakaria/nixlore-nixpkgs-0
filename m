From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gvisor: make the package updateable by nixpkgs-update
Date: Sun, 20 Sep 2026 16:33:57 +0000
Message-ID: <565284.patch.03bdefee802c@nixpkgs.nixlore.dev>
In-Reply-To: <565284@nixpkgs.nixlore.dev>
References: <565284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565284/commits/03bdefee802cbebd57f0d635429c48712189a65d
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-update could never bump gvisor: src.rev is a raw commit on the
synthetic "go" branch and is not derived from `version`, so the Go
rewriter only substituted the version string, saw the same tarball and
stopped with "Hashes equal; no update necessary". There is no tag on that
branch to derive the revision from either.

Add a passthru.updateScript that resolves the "go" branch tip and the
latest `release-*` tag, writes `version`/`rev`, and lets nix-update
recompute the fixed-output hashes.

While here, drop the static fix-go-mod-tidy.diff (it no longer applies to
newer releases) and run `go mod tidy` in the fixed-output module
derivation instead, carrying go.mod/go.sum through the vendor directory.
---
 pkgs/by-name/gv/gvisor/fix-go-mod-tidy.diff | 40 ------------------
 pkgs/by-name/gv/gvisor/package.nix          | 32 ++++++++++++--
 pkgs/by-name/gv/gvisor/update.sh            | 46 +++++++++++++++++++++
 3 files changed, 75 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/gv/gvisor/fix-go-mod-tidy.diff
 create mode 100755 pkgs/by-name/gv/gvisor/update.sh

diff --git a/pkgs/by-name/gv/gvisor/fix-go-mod-tidy.diff b/pkgs/by-name/gv/gvisor/fix-go-mod-tidy.diff
deleted file mode 100644
index 339dfcab3e70..000000000000
--- a/pkgs/by-name/gv/gvisor/fix-go-mod-tidy.diff
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/go.mod b/go.mod
-index 60f4e32..87a9269 100644
---- a/go.mod
-+++ b/go.mod
-@@ -4,7 +4,6 @@ go 1.25.5
- 
- require (
- 	github.com/BurntSushi/toml v1.4.1-0.20240526193622-a339e1f7089c
--	github.com/bazelbuild/rules_go v0.44.2
- 	github.com/cenkalti/backoff v2.2.1+incompatible
- 	github.com/cilium/ebpf v0.12.3
- 	github.com/containerd/cgroups v1.0.4
-@@ -44,7 +43,6 @@ require (
- 	github.com/Microsoft/go-winio v0.6.0 // indirect
- 	github.com/Microsoft/hcsshim v0.9.12 // indirect
- 	github.com/containerd/ttrpc v1.1.2 // indirect
--	github.com/creack/pty v1.1.24 // indirect
- 	github.com/davecgh/go-spew v1.1.1 // indirect
- 	github.com/docker/go-events v0.0.0-20190806004212-e31b211e4f1c // indirect
- 	github.com/docker/go-units v0.4.0 // indirect
-@@ -53,7 +51,6 @@ require (
- 	github.com/golang/protobuf v1.5.4 // indirect
- 	github.com/google/go-cmp v0.7.0 // indirect
- 	github.com/google/gofuzz v1.2.0 // indirect
--	github.com/googleapis/enterprise-certificate-proxy v0.3.6 // indirect
- 	github.com/googleapis/gnostic v0.5.5 // indirect
- 	github.com/hashicorp/errwrap v1.1.0 // indirect
- 	github.com/hashicorp/go-multierror v1.1.1 // indirect
-@@ -68,11 +65,9 @@ require (
- 	go.opencensus.io v0.24.0 // indirect
- 	golang.org/x/net v0.44.0 // indirect
- 	golang.org/x/oauth2 v0.30.0 // indirect
--	golang.org/x/telemetry v0.0.0-20250908211612-aef8a434d053 // indirect
- 	golang.org/x/term v0.35.0 // indirect
- 	golang.org/x/text v0.29.0 // indirect
- 	golang.org/x/xerrors v0.0.0-20220907171357-04be3eba64a2 // indirect
--	google.golang.org/api v0.249.0 // indirect
- 	google.golang.org/genproto/googleapis/rpc v0.0.0-20250818200422-3122310a409c // indirect
- 	google.golang.org/grpc v1.75.1 // indirect
- 	gopkg.in/inf.v0 v0.9.1 // indirect
diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 40232cc38810..636dfd68481c 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -31,7 +31,7 @@ buildGoModule {
       --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
   '';
 
-  vendorHash = "sha256-8Zkgt5hegYEHnG1lF+wLgdru6t3l+Z/qKRvJHukZbPo=";
+  vendorHash = "sha256-RfumZ2XJ+68Y4oB27KpjAYhdFVmCnIUEYXBF7Yy/0IQ=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -60,9 +60,35 @@ buildGoModule {
     mv $out/bin/shim $out/bin/containerd-shim-runsc-v1
   '';
 
-  patches = [ ./fix-go-mod-tidy.diff ];
+  # The go.mod that gVisor publishes is not `go mod tidy`-clean: it still
+  # carries requirements that are not imported by any built package (for
+  # example the Bazel-only `github.com/bazelbuild/rules_go`), which makes
+  # `go mod vendor` fail. Tidy the module in the fixed-output module
+  # derivation, carry the result along in the vendor directory, and restore it
+  # before the main build. Doing this at build time (instead of with a static
+  # patch) keeps the package updateable by the update bot.
+  overrideModAttrs = oldAttrs: {
+    postPatch = (oldAttrs.postPatch or "") + ''
+      export GOCACHE=$TMPDIR/go-cache
+      export GOPATH=$TMPDIR/go
+      go mod tidy
+    '';
+    postBuild = (oldAttrs.postBuild or "") + ''
+      cp go.mod go.sum vendor/
+    '';
+  };
+
+  preBuild = ''
+    if [ -d vendor ]; then
+      chmod -R u+w vendor
+      cp vendor/go.mod vendor/go.sum .
+    fi
+  '';
 
-  passthru.tests = { inherit (nixosTests) gvisor; };
+  passthru = {
+    tests = { inherit (nixosTests) gvisor; };
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Application Kernel for Containers";
diff --git a/pkgs/by-name/gv/gvisor/update.sh b/pkgs/by-name/gv/gvisor/update.sh
new file mode 100755
index 000000000000..5dd96117b02a
--- /dev/null
+++ b/pkgs/by-name/gv/gvisor/update.sh
@@ -0,0 +1,46 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash coreutils curl gnused jq nix nix-update
+
+set -euo pipefail
+
+pkg=gvisor
+repo=google/gvisor
+package_file=pkgs/by-name/gv/gvisor/package.nix
+
+curl_args=(--fail --silent --show-error --location)
+if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+  curl_args+=(--user ":$GITHUB_TOKEN")
+fi
+
+# Releases are tagged `release-<YYYYMMDD>.<n>`.
+latest_version=$(
+  curl "${curl_args[@]}" "https://api.github.com/repos/$repo/releases/latest" \
+    | jq -r '.tag_name | sub("^release-"; "")'
+)
+
+# gVisor's buildable sources are generated by tools/go_branch.sh (it runs the
+# Bazel `//:gopath` target and rsyncs the result) onto the synthetic `go`
+# branch. There is no tag on that branch, so the revision cannot be derived
+# from ${version} and must be looked up separately.
+latest_rev=$(
+  curl "${curl_args[@]}" "https://api.github.com/repos/$repo/branches/go" \
+    | jq -r '.commit.sha'
+)
+
+current_version=$(sed -n 's|^[[:space:]]*version = "\([^"]*\)";|\1|p' "$package_file")
+current_rev=$(sed -n 's|^[[:space:]]*rev = "\([^"]*\)";|\1|p' "$package_file")
+
+if [[ "$current_version" == "$latest_version" && "$current_rev" == "$latest_rev" ]]; then
+  echo "$pkg is up to date: $current_version ($current_rev)"
+  exit 0
+fi
+
+echo "Updating $pkg $current_version ($current_rev) -> $latest_version ($latest_rev)"
+
+sed -i "s|^\([[:space:]]*version = \"\)[^\"]*\(\";\)|\1$latest_version\2|" "$package_file"
+sed -i "s|^\([[:space:]]*rev = \"\)[0-9a-f]\{40\}\(\";\)|\1$latest_rev\2|" "$package_file"
+
+# The revision is not derived from ${version}, so ask nix-update to only
+# recompute the fixed-output hashes (the source hash and the Go vendor hash)
+# instead of going through its usual version/tag discovery.
+nix-update "$pkg" --version=skip
