From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint.plugins.fanspeedslider: init at 0.2.3
Date: Sat, 23 May 2026 13:32:59 +0000
Message-ID: <523357.patch.ef142ff91d32@nixpkgs.nixlore.dev>
In-Reply-To: <523357@nixpkgs.nixlore.dev>
References: <523357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523357/commits/ef142ff91d3209d479dcaf07f7c0efde44f5fc6d
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octoprint/plugins.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index ea99883f164d..8186f1841fdf 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -186,6 +186,26 @@ in
     };
   };
 
+  fanspeedslider = buildPlugin rec {
+    pname = "fanspeedslider";
+    version = "0.2.3";
+    format = "setuptools";
+
+    src = fetchFromGitHub {
+      owner = "mival";
+      repo = "OctoPrint-FanSpeedSlider";
+      rev = version;
+      sha256 = "sha256-0Gp9EgaKyCnRQv4A1sNHquTRqjag2Oz/fDGVVo95FfY=";
+    };
+
+    meta = {
+      description = "Add a slider to control the speed of a parts cooling fan";
+      homepage = "https://github.com/ntoff/OctoPrint-FanSpeedSlider";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Superredstone ];
+    };
+  };
+
   firmwareupdater = buildPlugin rec {
     pname = "firmwareupdater";
     version = "1.14.0";
