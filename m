From: =?utf-8?q?Simon_J=C3=BCrgensmeyer?= <simon.juergensmeyer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epoch: init at 0.2.3, maintainers: add sj14
Date: Sat, 02 May 2026 12:34:54 +0000
Message-ID: <515862.patch.254cf44ab238@nixpkgs.nixlore.dev>
In-Reply-To: <515862@nixpkgs.nixlore.dev>
References: <515862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515862/commits/254cf44ab238e93965da79a4190f7a6c5e4cde45
X-GitHub-Login: sj14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  5 +++
 pkgs/by-name/ep/epoch/package.nix | 61 +++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ep/epoch/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 58100d013c3b..8da1b3ebd6d4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26678,6 +26678,11 @@
     githubId = 1328977;
     name = "Trent Small";
   };
+  sj14 = {
+    github = "sj14";
+    githubId = 6493966;
+    name = "Simon Jürgensmeyer";
+  };
   sjagoe = {
     email = "simon@simonjagoe.com";
     github = "sjagoe";
diff --git a/pkgs/by-name/ep/epoch/package.nix b/pkgs/by-name/ep/epoch/package.nix
new file mode 100644
index 000000000000..5543380aed29
--- /dev/null
+++ b/pkgs/by-name/ep/epoch/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "epoch";
+  version = "0.2.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sj14";
+    repo = "epoch";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-yrPN40FkF0EmrAoATMDTAShqVzDQc6mY9CyJdFhvTK4=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/COMMIT
+      git log -1 --pretty=%cd --date=format:'%Y-%m-%dT%H:%M:%SZ' > $out/SOURCE_DATE
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  subPackages = [ "cmd/epoch" ];
+
+  vendorHash = null;
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  preBuild = ''
+    ldflags+=(
+      -X main.commit=$(cat COMMIT)
+      -X main.date=$(cat SOURCE_DATE)
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/sj14/epoch";
+    description = "Easily convert epoch timestamps to human readable formats and vice versa";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sj14 ];
+  };
+})
