From: "Lucas Fernando Cardoso Nunes" <lucasfc.nunes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows.npiperelay: use maintained fork
Date: Fri, 05 Jun 2026 15:12:12 +0000
Message-ID: <528466.patch.ea0dd24ae819@nixpkgs.nixlore.dev>
In-Reply-To: <528466@nixpkgs.nixlore.dev>
References: <528466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528466/commits/ea0dd24ae819e0ddbe8a59cbab9010e379f945bb
X-GitHub-Login: lucasfcnunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../windows/npiperelay/default.nix            | 64 ++++++++++++++++---
 1 file changed, 55 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/windows/npiperelay/default.nix b/pkgs/os-specific/windows/npiperelay/default.nix
index a0c22a8552c5..704a1a7c7c71 100644
--- a/pkgs/os-specific/windows/npiperelay/default.nix
+++ b/pkgs/os-specific/windows/npiperelay/default.nix
@@ -1,27 +1,73 @@
 {
   lib,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
+  nix-update-script,
+  stdenv,
+  testers,
+  testWithWine ? true,
+  wine64,
 }:
 
-buildGoModule rec {
+buildGo125Module (finalAttrs: {
   pname = "npiperelay";
-  version = "0.1.0";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
-    owner = "jstarks";
+    owner = "albertony";
     repo = "npiperelay";
-    rev = "v${version}";
-    sha256 = "sha256-cg4aZmpTysc8m1euxIO2XPv8OMnBk1DwhFcuIFHF/1o=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kH2QXhzEfkR4EBHTBsTFxresRtvDpPVRf4ad+jRyAHg=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $out rev-parse HEAD > $out/COMMIT
+      # in format of 0000-00-00T00:00:00Z (RFC3339)
+      date -u -d "@$(git -C $out log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
   };
 
   vendorHash = null;
 
+  # INFO: no explicit ldflags are set in the https://github.com/albertony/npiperelay/blob/v1.11.2/.goreleaser.yml
+  # using default https://goreleaser.com/resources/cookbooks/using-main.version/
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.builtBy=nixpkgs"
+    # "-X main.commit=${finalAttrs.src.rev}"
+    # "-X main.date=1970-01-01T00:00:00Z"
+  ];
+
+  # ldflags based on metadata from git and source
+  preBuild = ''
+    ldflags+=" -X main.commit=$(cat COMMIT)"
+    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
+  '';
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  passthru.updateScript = nix-update-script { };
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command =
+      (if (testWithWine && stdenv.hostPlatform.isLinux) then "${lib.getExe wine64} " else "")
+      + "${finalAttrs.meta.mainProgram}";
+    version = "${finalAttrs.pname} ${finalAttrs.src.tag}";
+  };
+
   meta = {
     description = "Access Windows named pipes from WSL";
-    homepage = "https://github.com/jstarks/npiperelay";
+    homepage = "https://github.com/albertony/npiperelay";
+    changelog = "https://github.com/albertony/npiperelay/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.shlevy ];
-    platforms = lib.platforms.windows;
+    # INFO: use pkgs.pkgsCross.mingwW64.windows.npiperelay in WSL
+    # Linux is added here to allow building and running npiperelay.exe from WSL,
+    # but it is not the primary target platform
+    platforms = lib.platforms.windows ++ lib.platforms.linux;
+    mainProgram = "${finalAttrs.pname}.exe";
   };
-}
+})
