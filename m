From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongodb-compass: 1.49.12 -> 1.49.15
Date: Thu, 22 Oct 2026 03:29:45 +0000
Message-ID: <577173.patch.f545a8f06d03@nixpkgs.nixlore.dev>
In-Reply-To: <577173@nixpkgs.nixlore.dev>
References: <577173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577173/commits/f545a8f06d031aa7c372ceb810cd8ef4b494d85b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix CVE-2026-113870 on release-26.05. Versions before 1.49.15
improperly escape BSON values when opening stored views for editing.

Adapt the backport to the release branch's 1.49.12 baseline and retain
x86_64-darwin support with the upstream 1.49.15 binary and hash.

(cherry picked from commit 8f294b5c3d9fecace00498ddf4970b50c04373cb)

Assisted-by: Codex (GPT-6-Astra)
---
 pkgs/by-name/mo/mongodb-compass/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index e58c680447d7..7125484509e7 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.49.12";
+  version = "1.49.15";
 
   selectSystem =
     attrs:
@@ -67,9 +67,9 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-syuoNZ2MmPHgTi55HioqkYQzS1LsbzcgdWoFeM+z2Rg=";
-      x86_64-darwin = "sha256-UZbekew0ZDif+Y/Z7Pi9azrezW17gnRSHBqA4XoOhXc=";
-      aarch64-darwin = "sha256-BY5EUWJdPg4OJ7+ehCb/H8dIAoJVYlJnNcSPp0r/XfA=";
+      x86_64-linux = "sha256-dYZHCW4wMCZ08vmlnOEx3MKy4XDomnSO7UCiNU5a2Vs=";
+      x86_64-darwin = "sha256-/NUh4dIyrLgVP/ZqmFMXAMFR5SXsxHUaHBTO4jaqu7I=";
+      aarch64-darwin = "sha256-8kT0gmUrf8QGpKsKXOqJLU3yKPWmLsrKjkrOnM2knJo=";
     };
   };
 
