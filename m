From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] warpgate: 0.21.1 -> 0.23.1
Date: Fri, 15 May 2026 11:10:58 +0000
Message-ID: <520399.patch.eb4e24f39997@nixpkgs.nixlore.dev>
In-Reply-To: <520399@nixpkgs.nixlore.dev>
References: <520399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520399/commits/eb4e24f39997bb9f5141c96c6b9ccb35a9061e6f
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4296b8f8db26648a75ed006d75788a6cbe044c43)
---
 .../wa/warpgate/hardcode-version.patch        |  4 +--
 pkgs/by-name/wa/warpgate/package.nix          |  9 ++++---
 .../warpgate/remove-nightly-rustflags.patch   | 26 +++++++++++++++++++
 3 files changed, 33 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/wa/warpgate/remove-nightly-rustflags.patch

diff --git a/pkgs/by-name/wa/warpgate/hardcode-version.patch b/pkgs/by-name/wa/warpgate/hardcode-version.patch
index a23cd10b01a8..8adadc7971dc 100644
--- a/pkgs/by-name/wa/warpgate/hardcode-version.patch
+++ b/pkgs/by-name/wa/warpgate/hardcode-version.patch
@@ -1,11 +1,11 @@
 diff --git a/warpgate-common/src/version.rs b/warpgate-common/src/version.rs
-index 07db547..2a7967f 100644
+index 0e7985a..62c2b67 100644
 --- a/warpgate-common/src/version.rs
 +++ b/warpgate-common/src/version.rs
 @@ -1,8 +1,3 @@
 -use git_version::git_version;
 -
- pub fn warpgate_version() -> &'static str {
+ pub const fn warpgate_version() -> &'static str {
 -    git_version!(
 -        args = ["--tags", "--always", "--dirty=-modified"],
 -        fallback = "unknown"
diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index 98afa711a0b9..9e994b4eae2c 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (
 
       patches = [ ./web-ui-package-json.patch ];
 
-      npmDepsHash = "sha256-MwcQL4nLN0kCMSubHbgtX3rGcA4xJjUuGv6nFgDXQtw=";
+      npmDepsHash = "sha256-jRY3vR9rwqQc1WjxIuPb797ZXXrgDYNZ947fERxJ0zA=";
 
       nativeBuildInputs = [ openapi-generator-cli ];
 
@@ -35,19 +35,20 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "warpgate";
-    version = "0.21.1";
+    version = "0.23.1";
 
     src = fetchFromGitHub {
       owner = "warp-tech";
       repo = "warpgate";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-j2F+Y3rEiAOybiNXD0vdo1kSdJQs78wnKD8n4JuR9VA=";
+      hash = "sha256-GayjhHkD9LtuR7dz7tw1smz4fPwOl8R9X9QTgx9snnM=";
     };
 
-    cargoHash = "sha256-HQdBBd+XX+7OgYrxuP+scmnG2unBVryPfA5/inflqMw=";
+    cargoHash = "sha256-Y3oVvQkZDmGmmxUYrWSP6qKZ4hgjly+t98PRmi88oaY=";
 
     patches = [
       (replaceVars ./hardcode-version.patch { inherit (finalAttrs) version; })
+      ./remove-nightly-rustflags.patch
     ];
 
     RUSTFLAGS = "--cfg tokio_unstable";
diff --git a/pkgs/by-name/wa/warpgate/remove-nightly-rustflags.patch b/pkgs/by-name/wa/warpgate/remove-nightly-rustflags.patch
new file mode 100644
index 000000000000..8046dce16f9e
--- /dev/null
+++ b/pkgs/by-name/wa/warpgate/remove-nightly-rustflags.patch
@@ -0,0 +1,26 @@
+diff --git a/Cargo.toml b/Cargo.toml
+index 0e92acb..d187ebc 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -100,21 +100,3 @@ strip = "debuginfo"
+ [profile.coverage]
+ inherits = "dev"
+ # rustflags = ["-Cinstrument-coverage"]
+-
+-[profile.dev.package.aws-sdk-ec2]
+-rustflags = ["-Zhint-mostly-unused"]
+-
+-[profile.release.package.aws-sdk-ec2]
+-rustflags = ["-Zhint-mostly-unused"]
+-
+-[profile.dev.package.aws-sdk-rds]
+-rustflags = ["-Zhint-mostly-unused"]
+-
+-[profile.release.package.aws-sdk-rds]
+-rustflags = ["-Zhint-mostly-unused"]
+-
+-[profile.dev.package.aws-sdk-eks]
+-rustflags = ["-Zhint-mostly-unused"]
+-
+-[profile.release.package.aws-sdk-eks]
+-rustflags = ["-Zhint-mostly-unused"]
