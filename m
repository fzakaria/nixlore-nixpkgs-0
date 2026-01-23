From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchFromCodeberg: init
Date: Fri, 23 Jan 2026 23:57:04 +0000
Message-ID: <483216.patch.dcc52f012439@nixpkgs.nixlore.dev>
In-Reply-To: <483216@nixpkgs.nixlore.dev>
References: <483216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483216/commits/dcc52f0124398d37e1c10c5778dcbfa6ac3433dc
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's 'fetchFromGitea', with the domain already set.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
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
index 13ce3260d34a..5004d2adc5a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -645,6 +645,8 @@ with pkgs;
 
   fetchFromGitea = callPackage ../build-support/fetchgitea { };
 
+  fetchFromCodeberg = callPackage ../build-support/fetchcodeberg { };
+
   fetchFromGitHub = callPackage ../build-support/fetchgithub { };
 
   fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
