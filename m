From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-alertmanager: 0.31.1 -> 0.33.0
Date: Wed, 01 Jul 2026 21:43:24 +0000
Message-ID: <537588.patch.a26898e1e3ae@nixpkgs.nixlore.dev>
In-Reply-To: <537588@nixpkgs.nixlore.dev>
References: <537588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537588/commits/a26898e1e3ae9bbacfc46e6d40fd16a80420e3f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/prometheus/alertmanager/releases/tag/v0.32.0
https://github.com/prometheus/alertmanager/releases/tag/v0.32.1
https://github.com/prometheus/alertmanager/releases/tag/v0.32.2
https://github.com/prometheus/alertmanager/releases/tag/v0.33.0
---
 .../pr/prometheus-alertmanager/elm-srcs.nix   |  82 ++++++++++++++++++
 .../pr/prometheus-alertmanager/elm-ui.nix     |  40 +++++++++
 .../pr/prometheus-alertmanager/package.nix    |  18 +++-
 .../pr/prometheus-alertmanager/registry.dat   | Bin 0 -> 436 bytes
 4 files changed, 136 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-alertmanager/elm-srcs.nix
 create mode 100644 pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
 create mode 100644 pkgs/by-name/pr/prometheus-alertmanager/registry.dat

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/elm-srcs.nix b/pkgs/by-name/pr/prometheus-alertmanager/elm-srcs.nix
new file mode 100644
index 000000000000..0d89c018d66f
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-alertmanager/elm-srcs.nix
@@ -0,0 +1,82 @@
+{
+
+  "NoRedInk/elm-json-decode-pipeline" = {
+    sha256 = "0y25xn0yx1q2xlg1yx1i0hg4xq1yxx6yfa99g272z8162si75hnl";
+    version = "1.0.0";
+  };
+
+  "elm/browser" = {
+    sha256 = "1apmvyax93nvmagwj00y16zx10kfv640cxpi64xgqbgy7d2wphy4";
+    version = "1.0.0";
+  };
+
+  "elm/core" = {
+    sha256 = "10kr86h4v5h4p0586q406a5wbl8xvr1jyrf6097zp2wb8sv21ylw";
+    version = "1.0.0";
+  };
+
+  "elm/html" = {
+    sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
+    version = "1.0.0";
+  };
+
+  "elm/http" = {
+    sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
+    version = "1.0.0";
+  };
+
+  "elm/json" = {
+    sha256 = "1g0hafkqf2q633r7ir9wxpb1lnlzskhpsyi0h5bkzj0gl072zfnb";
+    version = "1.0.0";
+  };
+
+  "elm/parser" = {
+    sha256 = "0a3cxrvbm7mwg9ykynhp7vjid58zsw03r63qxipxp3z09qks7512";
+    version = "1.1.0";
+  };
+
+  "elm/regex" = {
+    sha256 = "0lijsp50w7n1n57mjg6clpn9phly8vvs07h0qh2rqcs0f1jqvsa2";
+    version = "1.0.0";
+  };
+
+  "elm/time" = {
+    sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
+    version = "1.0.0";
+  };
+
+  "elm/url" = {
+    sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
+    version = "1.0.0";
+  };
+
+  "justinmimbs/time-extra" = {
+    sha256 = "0s5r0w5dfyrwpkgx594p3z39zrvz2gnxfzb6qlddwfibiaj2nfz9";
+    version = "1.1.0";
+  };
+
+  "rtfeldman/elm-iso8601-date-strings" = {
+    sha256 = "1n4zhm00m37fgy4vb6cayplm4yz6k78ijbmqajrqfnbsyc26p8wr";
+    version = "1.1.2";
+  };
+
+  "elm/random" = {
+    sha256 = "138n2455wdjwa657w6sjq18wx2r0k60ibpc4frhbqr50sncxrfdl";
+    version = "1.0.0";
+  };
+
+  "elm/virtual-dom" = {
+    sha256 = "0hm8g92h7z39km325dlnhk8n00nlyjkqp3r3jppr37k2k13md6aq";
+    version = "1.0.0";
+  };
+
+  "justinmimbs/date" = {
+    sha256 = "0gl31dsbzryc29749wwi4jfnidsyicbplawmc8ar1vbxaa39ld0v";
+    version = "3.2.0";
+  };
+
+  "elm-explorations/test" = {
+    sha256 = "0rpynrm9irgzyynd1bws0xspww5lnwv7w7998750jb8kcrw39h0n";
+    version = "1.0.0";
+  };
+}
diff --git a/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix b/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
new file mode 100644
index 000000000000..8beaa9c5f34e
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
@@ -0,0 +1,40 @@
+{
+  buildNpmPackage,
+  elmPackages,
+  prometheus-alertmanager,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "alertmanager-elm-ui";
+  inherit (prometheus-alertmanager) src version meta;
+
+  sourceRoot = "${finalAttrs.src.name}/ui/app";
+
+  postPatch = ''
+    # don't download elm from github
+    sed -i '/"elm":/d' package.json
+  '';
+
+  postConfigure = (
+    elmPackages.fetchElmDeps {
+      # elm2nix convert > elm-srcs.nix
+      elmPackages = import ./elm-srcs.nix;
+      elmVersion = elmPackages.elm.version;
+      # elm2nix snapshot > registry.dat
+      registryDat = ./registry.dat;
+    }
+  );
+
+  npmDepsHash = "sha256-2flvNJXsOhE0k10Eu8kWo3p3aAABFB/f3yeYNrIztpw=";
+
+  nativeBuildInputs = [
+    elmPackages.elm
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    cp -r dist/* $out/
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/pr/prometheus-alertmanager/package.nix b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
index f3e355a782c3..b93f61f28b4d 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/package.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
@@ -2,24 +2,31 @@
   lib,
   go,
   buildGoModule,
+  callPackage,
   fetchFromGitHub,
   installShellFiles,
   nixosTests,
   versionCheckHook,
 }:
 
+let
+  elmUi = callPackage ./elm-ui.nix { };
+in
 buildGoModule (finalAttrs: {
   pname = "alertmanager";
-  version = "0.31.1";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "alertmanager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HkM2bpZ0vM/Uoj9cFEAKi56Cj5ixcx65dH1pJNkK6WQ=";
+    hash = "sha256-VXhu50KERPb4FDdcNDMftBqZVk2ipIphhejAE1wMSOk=";
   };
 
-  vendorHash = "sha256-X8BiQ9OSXj56mbjmb0AFaSsAWGwDhhMV/RztklxHYa4=";
+  postPatch = ''
+    cp -r ${elmUi}/. ui/app/dist
+  '';
+  vendorHash = "sha256-t5jQtccln3dfcHlnEOnLQHfjzfU9kY9Y7q+r4AigvBE=";
 
   subPackages = [
     "cmd/alertmanager"
@@ -48,7 +55,10 @@ buildGoModule (finalAttrs: {
     installShellCompletion amtool.zsh
   '';
 
-  passthru.tests = { inherit (nixosTests.prometheus) alertmanager; };
+  passthru = {
+    inherit elmUi;
+    tests = { inherit (nixosTests.prometheus) alertmanager; };
+  };
 
   nativeInstallCheckInputs = [
     versionCheckHook
diff --git a/pkgs/by-name/pr/prometheus-alertmanager/registry.dat b/pkgs/by-name/pr/prometheus-alertmanager/registry.dat
new file mode 100644
index 0000000000000000000000000000000000000000..aa46dccf68140dcfe0cb5ced7c5b288fc19252a2
GIT binary patch
literal 436
zcmZR8009WaAi&|5AC#KnnU^h*nv<)WRh*xvo06KGpOUIukXewLlbM&w2vy3!z`&fE
zlgpk|lwV$)T7)LdlAK?Ju9PLCBsT|LT}DYs0lFB-S~M}Xg2W<_EeK(d<!nWXc`5n1
z2tlxuSc_8AQ!CH}SxPc<(H+EGT7>Q%?y}6HlG4N+T~uQQK%tRZQIL~glvt9PpI6LM
zl3HAXWCeFtX>mzrUT$V?QZY+PVo5496Fi)d<+wo3&`qr<DN1BSXy+^{NlVR1$xX}y
c2YY65zJ-~Ap)SZA-Qtp>%)InsMn<@S0CZ(n1poj5

literal 0
HcmV?d00001

