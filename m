From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchFromCodeberg: init
Date: Sun, 08 Feb 2026 01:58:23 +0000
Message-ID: <488172.patch.6186ad7bb048@nixpkgs.nixlore.dev>
In-Reply-To: <488172@nixpkgs.nixlore.dev>
References: <488172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488172/commits/6186ad7bb048a989fb42619d676120e740f4a8c9
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's 'fetchFromGitea', with the domain already set.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>

(cherry picked from commit dcc52f0124398d37e1c10c5778dcbfa6ac3433dc)
---
 pkgs/build-support/fetchcodeberg/default.nix | 2 ++
 pkgs/top-level/all-packages.nix              | 2 ++
 2 files changed, 4 insertions(+)
 create mode 100644 pkgs/build-support/fetchcodeberg/default.nix

diff --git a/pkgs/build-support/fetchcodeberg/default.nix b/pkgs/build-support/fetchcodeberg/default.nix
new file mode 100644
index 000000000000..4277e5a5613c
--- /dev/null
+++ b/pkgs/build-support/fetchcodeberg/default.nix
@@ -0,0 +1,2 @@
+{ lib, fetchFromGitea }:
+lib.makeOverridable (args: fetchFromGitea ({ domain = "codeberg.org"; } // args))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91008b59c94e..d7b97015f149 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -664,6 +664,8 @@ with pkgs;
 
   fetchFromGitea = callPackage ../build-support/fetchgitea { };
 
+  fetchFromCodeberg = callPackage ../build-support/fetchcodeberg { };
+
   fetchFromGitHub = callPackage ../build-support/fetchgithub { };
 
   fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
