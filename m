From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] advent-of-code-data: move to pkgs/by-name
Date: Sat, 10 Oct 2026 13:51:01 +0000
Message-ID: <572496.patch.82b8553ffd66@nixpkgs.nixlore.dev>
In-Reply-To: <572496@nixpkgs.nixlore.dev>
References: <572496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572496/commits/82b8553ffd66901213ffb4f2156fec6447dba685
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/advent-of-code-data/package.nix | 3 +++
 pkgs/top-level/all-packages.nix                 | 1 -
 2 files changed, 3 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ad/advent-of-code-data/package.nix

diff --git a/pkgs/by-name/ad/advent-of-code-data/package.nix b/pkgs/by-name/ad/advent-of-code-data/package.nix
new file mode 100644
index 000000000000..94000ebf9461
--- /dev/null
+++ b/pkgs/by-name/ad/advent-of-code-data/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.advent-of-code-data
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f5bb47463c1..3b6f119d3f0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -292,7 +292,6 @@ with pkgs;
 
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
-  advent-of-code-data = with python3Packages; toPythonApplication advent-of-code-data;
 
   cve = with python3Packages; toPythonApplication cvelib;
 
