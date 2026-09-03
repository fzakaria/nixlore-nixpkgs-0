From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwjs: mark as insecure
Date: Thu, 03 Sep 2026 16:01:48 +0000
Message-ID: <559566.patch.5f8e124749ba@nixpkgs.nixlore.dev>
In-Reply-To: <559566@nixpkgs.nixlore.dev>
References: <559566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559566/commits/5f8e124749ba78086bd8471eea573ff67a95507f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our version is old, and is based on an old Chromium.
---
 pkgs/by-name/nw/nwjs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index 838488ee21c7..220af28a79d9 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -175,5 +175,8 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.mikaelfangel ];
     mainProgram = "nw";
     license = lib.licenses.mit;
+    knownVulnerabilities = [
+      "Uses Chrome 139.0.7258.128, known to have many vulnerabilities."
+    ];
   };
 }
