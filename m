From: "hannahfluch" <hannah@diefluchs.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkminer: fix desktop file
Date: Mon, 18 Aug 2025 18:12:02 +0000
Message-ID: <434781.patch.2eebcd6b91e9@nixpkgs.nixlore.dev>
In-Reply-To: <434781@nixpkgs.nixlore.dev>
References: <434781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434781/commits/2eebcd6b91e9b0fe4c7be9a2c977a97955f37c73
X-GitHub-Login: hannahfluch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkminer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/networkminer/package.nix b/pkgs/by-name/ne/networkminer/package.nix
index fd605c8e7a3b..72186710e76a 100644
--- a/pkgs/by-name/ne/networkminer/package.nix
+++ b/pkgs/by-name/ne/networkminer/package.nix
@@ -39,6 +39,9 @@ buildDotnetModule rec {
     # Embedded base64-encoded app icon in resx fails to parse. Delete it
     sed -zi 's|<data name="$this.Icon".*</data>||g' NetworkMiner/NamedPipeForm.resx
     sed -zi 's|<data name="$this.Icon".*</data>||g' NetworkMiner/UpdateCheck.resx
+
+    # Remove the UTF-8 BOM from the desktop file.
+    dos2unix -r NetworkMiner/NetworkMiner.desktop
   '';
 
   nugetDeps = ./deps.json;
