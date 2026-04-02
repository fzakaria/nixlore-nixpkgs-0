From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] librelane: relax cloup dependency
Date: Thu, 02 Apr 2026 22:12:00 +0000
Message-ID: <506145.patch.704b8c7a1483@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145/commits/704b8c7a1483f0a5a35c1291d45129a112568731
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librelane/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index dac04ed6516b..a628a622a9d9 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -43,6 +43,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "click"
+    # librelane pins cloup<4; every name it imports from cloup still exists in
+    # cloup 4.0.0.
+    "cloup"
     # librelane pins ciel<3; only Family.by_name/get_ciel_home/fetch()
     # (unchanged in ciel 3.0.0) are used, so the pin is safe to relax.
     "ciel"
