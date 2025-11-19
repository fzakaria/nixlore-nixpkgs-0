From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earthly: move to earthbuild
Date: Wed, 19 Nov 2025 19:42:40 +0000
Message-ID: <463269.patch.5209fd4a8974@nixpkgs.nixlore.dev>
In-Reply-To: <463269@nixpkgs.nixlore.dev>
References: <463269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463269/commits/5209fd4a8974cfa93a52ecfbe0d03d5eaafe3ed3
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/earthbuild/package.nix | 73 ++++++++++++++++++++++++++
 pkgs/by-name/ea/earthly/package.nix    | 70 ------------------------
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 74 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/ea/earthbuild/package.nix
 delete mode 100644 pkgs/by-name/ea/earthly/package.nix

diff --git a/pkgs/by-name/ea/earthbuild/package.nix b/pkgs/by-name/ea/earthbuild/package.nix
new file mode 100644
index 000000000000..cc40c0ee1916
--- /dev/null
+++ b/pkgs/by-name/ea/earthbuild/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "earthbuild";
+  version = "0.8.17";
+
+  src = fetchFromGitHub {
+    owner = "EarthBuild";
+    repo = "earthbuild";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ATdNA9KjAXsxMiez3AF6TxK7OujNDABY8jB6hXeSNpc=";
+  };
+
+  vendorHash = "sha256-49FWzLHEbgwWOXT1uPshdY5risFHInA541Mfhu7v08A=";
+
+  __structuredAttrs = true;
+  subPackages = [
+    "cmd/earthly"
+    "cmd/debugger"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=v${finalAttrs.version}"
+    "-X main.DefaultBuildkitdImage=docker.io/earthbuild/buildkitd:v${finalAttrs.version}"
+    "-X main.GitSha=v${finalAttrs.version}"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-extldflags '-static'"
+  ];
+
+  tags = [
+    "dfrunmount"
+    "dfrunnetwork"
+    "dfrunsecurity"
+    "dfsecrets"
+    "dfssh"
+  ];
+
+  postInstall = ''
+    mv $out/bin/debugger $out/bin/earthly-debugger
+    ln -s $out/bin/earthly-debugger $out/bin/earth-debugger
+    ln -s $out/bin/earthly $out/bin/earth
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  meta = {
+    description = "Build automation for the container era";
+    mainProgram = "earth";
+    homepage = "https://earthbuild.dev/";
+    changelog = "https://github.com/EarthBuild/earthbuild/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      zoedsoupe
+      konradmalik
+    ];
+  };
+})
diff --git a/pkgs/by-name/ea/earthly/package.nix b/pkgs/by-name/ea/earthly/package.nix
deleted file mode 100644
index f941009299fc..000000000000
--- a/pkgs/by-name/ea/earthly/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  stdenv,
-  testers,
-  earthly,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "earthly";
-  version = "0.8.16";
-
-  src = fetchFromGitHub {
-    owner = "earthly";
-    repo = "earthly";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-2+Ya5i6V2QDzHsYR+Ro14u0VWR3wrQJHZRXBatGC8BA=";
-  };
-
-  vendorHash = "sha256-kEgg7zrT69X4yrsGtLyvnrGQ7+sXaEzdqd4Fz7rpFyg=";
-  subPackages = [
-    "cmd/earthly"
-    "cmd/debugger"
-  ];
-
-  env.CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=v${finalAttrs.version}"
-    "-X main.DefaultBuildkitdImage=docker.io/earthly/buildkitd:v${finalAttrs.version}"
-    "-X main.GitSha=v${finalAttrs.version}"
-    "-X main.DefaultInstallationName=earthly"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-extldflags '-static'"
-  ];
-
-  tags = [
-    "dfrunmount"
-    "dfrunnetwork"
-    "dfrunsecurity"
-    "dfsecrets"
-    "dfssh"
-  ];
-
-  postInstall = ''
-    mv $out/bin/debugger $out/bin/earthly-debugger
-  '';
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = earthly;
-      version = "v${finalAttrs.version}";
-    };
-  };
-
-  meta = {
-    description = "Build automation for the container era";
-    homepage = "https://earthly.dev/";
-    changelog = "https://github.com/earthly/earthly/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      zoedsoupe
-      konradmalik
-    ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a2f515b42732..0d5b1662c775 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -695,6 +695,7 @@ mapAliases {
   e17gtk = throw "'e17gtk' has been removed because it was archived upstream."; # Added 2026-01-15
   e-search = throw "'e-search' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   eagle = throw "'eagle' has been removed because official support ends 2026-06-07. It depended on qt5 webengine, which was removed for its numerous security issues. For more details, see the autodesk announcement at https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Autodesk-EAGLE-Announcement-Next-steps-and-FAQ.html"; # Added 2026-04-26
+  earthly = warnAlias "'earthly' has been discontinued. It is replaced by a community fork 'earthbuild'" earthbuild; # Added 2025-11-19
   eask = throw "'eask' has been renamed to/replaced by 'eask-cli'"; # Converted to throw 2025-10-27
   easyloggingpp = throw "easyloggingpp has been removed, as it is deprecated upstream and does not build with CMake 4"; # Added 2025-09-17
   ebpf-verifier = warnAlias "'ebpf-verifier' has been renamed to 'prevail'" prevail; # Added 2026-04-01
