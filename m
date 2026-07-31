From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] warpgate: 0.23.4 -> 0.26.1
Date: Fri, 31 Jul 2026 22:18:02 +0000
Message-ID: <547912.patch.cb6cf43fc784@nixpkgs.nixlore.dev>
In-Reply-To: <547912@nixpkgs.nixlore.dev>
References: <547912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547912/commits/cb6cf43fc7841c9962239eb2e3a5462e84f93ba3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major changes:
https://github.com/warp-tech/warpgate/releases/tag/v0.24.0
https://github.com/warp-tech/warpgate/releases/tag/v0.25.0
https://github.com/warp-tech/warpgate/releases/tag/v0.26.0

Security releases:
https://github.com/warp-tech/warpgate/releases/tag/v0.25.5
https://github.com/warp-tech/warpgate/releases/tag/v0.25.6

(cherry picked from commit 2bf96755ad2b847656b84002b560b6577501c52a)
---
 .../wa/warpgate/hardcode-version.patch        | 10 +++++++--
 pkgs/by-name/wa/warpgate/package.nix          |  8 +++----
 .../warpgate/remove-nightly-rustflags.patch   | 21 ++++++++++++-------
 3 files changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/wa/warpgate/hardcode-version.patch b/pkgs/by-name/wa/warpgate/hardcode-version.patch
index 8adadc7971dc..359c7bd04c10 100644
--- a/pkgs/by-name/wa/warpgate/hardcode-version.patch
+++ b/pkgs/by-name/wa/warpgate/hardcode-version.patch
@@ -2,12 +2,18 @@ diff --git a/warpgate-common/src/version.rs b/warpgate-common/src/version.rs
 index 0e7985a..62c2b67 100644
 --- a/warpgate-common/src/version.rs
 +++ b/warpgate-common/src/version.rs
-@@ -1,8 +1,3 @@
+@@ -1,14 +1,3 @@
 -use git_version::git_version;
 -
  pub const fn warpgate_version() -> &'static str {
 -    git_version!(
--        args = ["--tags", "--always", "--dirty=-modified"],
+-        args = [
+-            "--tags",
+-            "--always",
+-            "--dirty=-modified",
+-            "--match",
+-            "v[0-9]*"
+-        ],
 -        fallback = "unknown"
 -    )
 +    "v@version@"
diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index a6d9608cdd83..c4b7f235f543 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (
 
       patches = [ ./web-ui-package-json.patch ];
 
-      npmDepsHash = "sha256-JW3nibMIETj5PQcaNRS5UVZgguSvGd9Bw8uGD3kb5uM=";
+      npmDepsHash = "sha256-McQI5EmTfrbdcWnYRsoRHjhZphrZVaV/fN9i9MX8XF0=";
 
       nativeBuildInputs = [ openapi-generator-cli ];
 
@@ -36,16 +36,16 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "warpgate";
-    version = "0.23.4";
+    version = "0.26.1";
 
     src = fetchFromGitHub {
       owner = "warp-tech";
       repo = "warpgate";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-/IhnDBQq7Ed5vaGiCHNTcE7Uu9b9VrBN1ipCd2Tai1o=";
+      hash = "sha256-1Dg7bzhBQNe+u90Tw+kcmVaxV5IK0/t505HZr18qP5I=";
     };
 
-    cargoHash = "sha256-PRR+bzvmWcWUVdV1HqDqD08SwvDCvGXMvkIVoFEnaQI=";
+    cargoHash = "sha256-A5rRLrqlAZV/3ID8F+wUO8OP3Ocivg7vYrNDiMqRKik=";
 
     patches = [
       (replaceVars ./hardcode-version.patch { inherit (finalAttrs) version; })
diff --git a/pkgs/by-name/wa/warpgate/remove-nightly-rustflags.patch b/pkgs/by-name/wa/warpgate/remove-nightly-rustflags.patch
index 8046dce16f9e..caa2ceba247d 100644
--- a/pkgs/by-name/wa/warpgate/remove-nightly-rustflags.patch
+++ b/pkgs/by-name/wa/warpgate/remove-nightly-rustflags.patch
@@ -2,25 +2,30 @@ diff --git a/Cargo.toml b/Cargo.toml
 index 0e92acb..d187ebc 100644
 --- a/Cargo.toml
 +++ b/Cargo.toml
-@@ -100,21 +100,3 @@ strip = "debuginfo"
+@@ -1,5 +1,3 @@
+-cargo-features = ["profile-rustflags"]
+-
+ [workspace]
+ members = [
+     "warpgate",
+@@ -160,20 +158,2 @@
  [profile.coverage]
  inherits = "dev"
- # rustflags = ["-Cinstrument-coverage"]
 -
 -[profile.dev.package.aws-sdk-ec2]
--rustflags = ["-Zhint-mostly-unused"]
+-hint-mostly-unused = true
 -
 -[profile.release.package.aws-sdk-ec2]
--rustflags = ["-Zhint-mostly-unused"]
+-hint-mostly-unused = true
 -
 -[profile.dev.package.aws-sdk-rds]
--rustflags = ["-Zhint-mostly-unused"]
+-hint-mostly-unused = true
 -
 -[profile.release.package.aws-sdk-rds]
--rustflags = ["-Zhint-mostly-unused"]
+-hint-mostly-unused = true
 -
 -[profile.dev.package.aws-sdk-eks]
--rustflags = ["-Zhint-mostly-unused"]
+-hint-mostly-unused = true
 -
 -[profile.release.package.aws-sdk-eks]
--rustflags = ["-Zhint-mostly-unused"]
+-hint-mostly-unused = true
