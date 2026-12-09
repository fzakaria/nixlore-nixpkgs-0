From: "Gabe Venberg" <gabevenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] janetPackages.spork: init at 1.2.0
Date: Wed, 09 Dec 2026 23:33:37 +0000
Message-ID: <600092.patch.a6ed878128eb@nixpkgs.nixlore.dev>
In-Reply-To: <600092@nixpkgs.nixlore.dev>
References: <600092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600092/commits/a6ed878128eb8bed1e5f4b3437dcc39b924a9634
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/janet-modules/default.nix |  2 ++
 pkgs/development/janet-modules/spork.nix   | 24 ++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/janet-modules/spork.nix

diff --git a/pkgs/development/janet-modules/default.nix b/pkgs/development/janet-modules/default.nix
index 5c921513c3a6..bfc94384ca62 100644
--- a/pkgs/development/janet-modules/default.nix
+++ b/pkgs/development/janet-modules/default.nix
@@ -55,5 +55,7 @@ lib.makeScope newScope (
     janetHooks = self.callPackage ./hooks { };
 
     buildJanetBundle = self.callPackage ./bundle.nix { };
+
+    spork = self.callPackage ./spork.nix { };
   }
 )
diff --git a/pkgs/development/janet-modules/spork.nix b/pkgs/development/janet-modules/spork.nix
new file mode 100644
index 000000000000..c821e537706e
--- /dev/null
+++ b/pkgs/development/janet-modules/spork.nix
@@ -0,0 +1,24 @@
+{
+  fetchFromGitHub,
+  buildJanetBundle,
+  lib,
+}:
+
+buildJanetBundle (finalAttrs: {
+  pname = "spork";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "janet-lang";
+    repo = "spork";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-aAM9USwh3ZifupHVPqu/aFyaLrTGlYnzV/88RDkpLjE=";
+  };
+
+  meta = {
+    description = "Various Janet utility modules - the official \"contrib\" library";
+    homepage = "https://github.com/janet-lang/spork";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GabeVenberg ];
+  };
+})
