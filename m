From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] circus: move to by-name
Date: Mon, 09 Feb 2026 20:57:40 +0000
Message-ID: <488849.patch.2c3e961b7b25@nixpkgs.nixlore.dev>
In-Reply-To: <488849@nixpkgs.nixlore.dev>
References: <488849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488849/commits/2c3e961b7b257aa3e5731e584430b5d729601de9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circus/package.nix | 1 +
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ci/circus/package.nix

diff --git a/pkgs/by-name/ci/circus/package.nix b/pkgs/by-name/ci/circus/package.nix
new file mode 100644
index 000000000000..61c16c756763
--- /dev/null
+++ b/pkgs/by-name/ci/circus/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication circus
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e78887424fb..c87b3f879ff8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2019,8 +2019,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  circus = with python3Packages; toPythonApplication circus;
-
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
     citrix_workspace_25_08_10
     ;
