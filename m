From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pip-audit: relax cyclonedx-python-lib
Date: Thu, 18 Sep 2025 02:06:41 +0000
Message-ID: <443931.patch.e4cbbcc4008b@nixpkgs.nixlore.dev>
In-Reply-To: <443931@nixpkgs.nixlore.dev>
References: <443931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443931/commits/e4cbbcc4008b4b37a56834a59b0ef1420893712a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pip-audit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pip-audit/package.nix b/pkgs/by-name/pi/pip-audit/package.nix
index 721a9a8fd921..dbe14b1af7c6 100644
--- a/pkgs/by-name/pi/pip-audit/package.nix
+++ b/pkgs/by-name/pi/pip-audit/package.nix
@@ -16,6 +16,8 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-j8ZKqE7PEwaCTUNnJunqM0A2eyuWfx8zG5i3nmZERow=";
   };
 
+  pythonRelaxDeps = [ "cyclonedx-python-lib" ];
+
   build-system = with python3.pkgs; [ flit-core ];
 
   dependencies =
