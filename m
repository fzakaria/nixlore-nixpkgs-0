From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okms-cli: 0.2.1 -> 0.3.5
Date: Wed, 13 Aug 2025 09:30:28 +0000
Message-ID: <433327.patch.e80b36ee1a07@nixpkgs.nixlore.dev>
In-Reply-To: <433327@nixpkgs.nixlore.dev>
References: <433327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433327/commits/e80b36ee1a07228e74afc32656df75e3e223ab65
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okms-cli/package.nix | 21 ++++++++++-----------
 pkgs/top-level/all-packages.nix      |  4 ----
 2 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ok/okms-cli/package.nix b/pkgs/by-name/ok/okms-cli/package.nix
index cbcf63af5d5c..9e06126fd3e2 100644
--- a/pkgs/by-name/ok/okms-cli/package.nix
+++ b/pkgs/by-name/ok/okms-cli/package.nix
@@ -3,34 +3,33 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  okms-cli,
   testers,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "okms-cli";
-  version = "0.2.1";
+  version = "0.3.5";
 
   src = fetchFromGitHub {
     owner = "ovh";
     repo = "okms-cli";
-    tag = "v${version}";
-    hash = "sha256-inDE/Vexn7efzxfa/ali+mhyioBWjDPRlDznYyChTtI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zYhK2ulFVw7XlhoKrN9JoZg8lUFisfKS/Iez+Ll0eME=";
   };
 
-  vendorHash = "sha256-l8Z5cAfWHWz8mBVioltuNg+jaNwySU/Y4z3z2X86h/s=";
+  vendorHash = "sha256-LFZ4dsWnODHLFc6k7p+Rd3zR0befCSOZLanwUFIWRl0=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
-    "-X main.commit=${src.rev}"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
     "-X main.date=unknown"
   ];
 
   passthru = {
     tests.version = testers.testVersion {
-      package = okms-cli;
+      package = finalAttrs.finalPackage;
       command = "okms version";
     };
     updateScript = nix-update-script { };
@@ -38,10 +37,10 @@ buildGoModule rec {
 
   meta = {
     homepage = "https://github.com/ovh/okms-cli";
-    changelog = "https://github.com/ovh/okms-cli/releases/tag/v${version}";
+    changelog = "https://github.com/ovh/okms-cli/releases/tag/v${finalAttrs.version}";
     description = "Command Line Interface to interact with your OVHcloud KMS services";
     mainProgram = "okms";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.anthonyroussel ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc0a803f97f5..7e6fc9811ae5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13027,10 +13027,6 @@ with pkgs;
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins { });
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix { };
 
-  okms-cli = callPackage ../by-name/ok/okms-cli/package.nix {
-    buildGoModule = buildGo123Module;
-  };
-
   omegat = callPackage ../applications/misc/omegat.nix { };
 
   openambit = qt5.callPackage ../applications/misc/openambit { };
