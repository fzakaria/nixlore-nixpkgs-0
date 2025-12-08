From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] k3s: replace go list command to work with vendored dependencies
Date: Mon, 08 Dec 2025 11:20:26 +0000
Message-ID: <468946.patch.1dfc35ac7f05@nixpkgs.nixlore.dev>
In-Reply-To: <468946@nixpkgs.nixlore.dev>
References: <468946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468946/commits/1dfc35ac7f0565ce81a953ed864b984b705b6cb7
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a6fc0a7643da7c4273499d5b73060e319fa11da)
---
 pkgs/applications/networking/cluster/k3s/builder.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 2e002dd47777..ddb5a5221440 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -355,6 +355,13 @@ buildGoModule (finalAttrs: {
                  GOARCH="${pkgsBuildBuild.go.GOARCH}" \
                  CC="${pkgsBuildBuild.stdenv.cc}/bin/cc" \
                  "''${GO}" generate'
+
+    # Add the -e flag to process "errornous" packages. We need to modify this because the upstream
+    # build-time version detection doesn't work with a vendor directory.
+    substituteInPlace scripts/version.sh \
+      --replace-fail \
+        "go list -mod=readonly -m -f '{{if .Replace}}{{.Replace.Version}}{{else}}{{.Version}}{{end}}' \$1" \
+        "go list -mod=readonly -e -m -f '{{if .Replace}}{{.Replace.Version}}{{else}}{{.Version}}{{end}}' \$1"
   '';
 
   # Important utilities used by the kubelet, see
