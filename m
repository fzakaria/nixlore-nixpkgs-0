From: "tiagoflopes" <tiagoflopes@ua.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] learnharness: init at 5.0.5
Date: Fri, 06 Nov 2026 19:56:28 +0000
Message-ID: <584139.patch.5e593c93a712@nixpkgs.nixlore.dev>
In-Reply-To: <584139@nixpkgs.nixlore.dev>
References: <584139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584139/commits/5e593c93a7128a9ede404a98a44efd2df8f0c2fb
X-GitHub-Login: tiagoflopes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/learnharness/default.nix             | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/misc/learnharness/default.nix

diff --git a/pkgs/applications/misc/learnharness/default.nix b/pkgs/applications/misc/learnharness/default.nix
new file mode 100644
index 000000000000..d72a5c427e17
--- /dev/null
+++ b/pkgs/applications/misc/learnharness/default.nix
@@ -0,0 +1,19 @@
+{ lib, fetchurl, appimageTools }:
+
+appimageTools.wrapType2 rec {
+  pname = "learnharness";
+  version = "0.5.0";
+
+  src = fetchurl {
+    url = "https://github.com/amosblomqvist/learnharness/releases/download/v${version}/LearnHarness-${version}-x86_64.AppImage";
+    hash = "sha256-tb2EmK1TyiqOtwgHNK8OxaquwbtqxV8kboUCnMumncM=";
+  };
+
+  meta = with lib; {
+    description = "LearnHarness uses AI agents to plan and teach lessons from your current understanding to your goal.";
+    homepage = "https://github.com/amosblomqvist/learnharness";
+    license = licenses.agpl3Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ "tiagoflopes" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a37f59f0636f..714fca8a17e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8431,6 +8431,8 @@ with pkgs;
 
   kubectl-convert = kubectl.convert;
 
+  learnharness = callPackage ../applications/misc/learnharness { };
+
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
   linkerd_stable = linkerd;
