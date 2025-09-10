From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.aws: init at 0-unstable-2023-08-03
Date: Wed, 10 Sep 2025 14:31:54 +0000
Message-ID: <441793.patch.5fdfa23c346f@nixpkgs.nixlore.dev>
In-Reply-To: <441793@nixpkgs.nixlore.dev>
References: <441793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441793/commits/5fdfa23c346f6cb871d4dc151b2e25cc3cc773e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 154ae2fcd8c9fdf05496d0cf70a83487cee89135)
---
 pkgs/shells/fish/plugins/aws.nix     | 23 +++++++++++++++++++++++
 pkgs/shells/fish/plugins/default.nix |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/aws.nix

diff --git a/pkgs/shells/fish/plugins/aws.nix b/pkgs/shells/fish/plugins/aws.nix
new file mode 100644
index 000000000000..e67791474c16
--- /dev/null
+++ b/pkgs/shells/fish/plugins/aws.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "aws";
+  version = "0-unstable-2023-08-03";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "plugin-aws";
+    rev = "e53a1de3f826916cb83f6ebd34a7356af8f754d1";
+    hash = "sha256-l17v/aJ4PkjYM8kJDA0zUo87UTsfFqq+Prei/Qq0DRA=";
+  };
+
+  meta = {
+    description = "Completions and integrations with the AWS CLI";
+    homepage = "https://github.com/oh-my-fish/plugin-aws";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 6036ddb40aa5..595bec8db84b 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -12,6 +12,8 @@ lib.makeScope newScope (
 
     autopair = callPackage ./autopair.nix { };
 
+    aws = callPackage ./aws.nix { };
+
     bang-bang = callPackage ./bang-bang.nix { };
 
     bobthefish = callPackage ./bobthefish.nix { };
