From: "Michael Tibben" <mtibben@groq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: ensure determinism by not writing python bytecode
Date: Mon, 20 Oct 2025 01:07:37 +0000
Message-ID: <453670.patch.32d9fed9c100@nixpkgs.nixlore.dev>
In-Reply-To: <453670@nixpkgs.nixlore.dev>
References: <453670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453670/commits/32d9fed9c100217bd519a038456f355c4261c39b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c788316a54859fae236a3e12a20f34b8ccfe0480)
---
 pkgs/tools/admin/google-cloud-sdk/default.nix             | 2 ++
 pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index c5e7a015bd3d..b92dcf5e3100 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -158,6 +158,8 @@ stdenv.mkDerivation rec {
   installCheckPhase = ''
     # Avoid trying to write logs to homeless-shelter
     export HOME=$(mktemp -d)
+    # Prevent Python from writing bytecode to ensure build determinism
+    export PYTHONDONTWRITEBYTECODE=1
     $out/bin/gcloud version --format json | jq '."Google Cloud SDK"' | grep "${version}"
     $out/bin/gsutil version | grep -w "$(cat platform/gsutil/VERSION)"
   '';
diff --git a/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix b/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
index 2e704194f69a..efa77bac2498 100644
--- a/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/withExtraComponents.nix
@@ -81,6 +81,8 @@ symlinkJoin {
   postBuild = ''
     sed -i ';' $out/google-cloud-sdk/bin/.gcloud-wrapped
     sed -i -e "s#${google-cloud-sdk}#$out#" "$out/google-cloud-sdk/bin/gcloud"
+    # Prevent Python from writing bytecode to ensure build determinism
+    export PYTHONDONTWRITEBYTECODE=1
     ${installCheck}
   '';
 }
