From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: move pkgs to by-name
Date: Fri, 25 Sep 2026 09:52:57 +0000
Message-ID: <564934.c5830408168@nixpkgs.nixlore.dev>
In-Reply-To: <564934@nixpkgs.nixlore.dev>
References: <564934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564934#issuecomment-5830408168
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went through the diff again. No obvious issues.

I [ran nixpkgs-review](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/36118606400), which failed due to internal errors with https://github.com/Defelo/nixpkgs-review-gha/pull/166, but was able to build most things. _(EDIT: got it to run using just that PR without upstream merged)_.

On linux, everything not marked as 'broken' built.
```json
"broken": [
  {
    "aliases": [],
    "name": "intellij-idea-oss"
  },
  {
    "aliases": [],
    "name": "jetbrains.plugins.tests.empty"
  },
  {
    "aliases": [],
    "name": "pycharm-oss"
  },
  {
    "aliases": [],
    "name": "jetbrains.plugins.tests.stored-correctly"
  }
],
```
On darwin `pycharm` [failed](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/36118606400/job/108018556867#step:6:1004):
```
pycharm> Running phase: unpackPhase
pycharm> unpacking source archive /nix/store/qydf12l21mxab2rn9fmszvp5yin153di-pycharm-2026.2.0.1-aarch64.dmg
error: Cannot build '/nix/store/92pjf0wjwfiwyqq1ivpvdyyx98bpfm4m-pycharm-2026.2.0.1.drv'.
         Reason: builder failed with exit code 2.
         Output paths:
           /nix/store/jpry30an8diimplc7d8flifcphgdxy91-pycharm-2026.2.0.1
```

I also tested ` nix-shell maintainers/scripts/update.nix --argstr package intellij-idea` locally, which successfully updated:
```diff
diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
index 3cbc8db929e4..21ddf6d8b2ab 100644
--- a/pkgs/by-name/in/intellij-idea/package.nix
+++ b/pkgs/by-name/in/intellij-idea/package.nix
@@ -17,16 +17,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.2.tar.gz";
-      hash = "sha256-8cxTKaet86s72IhnRBA/fTvPHKEuaZdi7Nm//lczX4s=";
+      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.3.tar.gz";
+      hash = "sha256-aHUciuTUlAclHNGX33lfvtkbb9yF0QxzxGSameSWqzc=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.2-aarch64.tar.gz";
-      hash = "sha256-BLq6b7EDSuv7+G6LVRhsgYuT27vhMQEpdXGP9/cHQPU=";
+      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.3-aarch64.tar.gz";
+      hash = "sha256-hzKG3WQGlxojEYJ+3WbFYGDDRVgqSmsXdOOSUYOwLsU=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.2-aarch64.dmg";
-      hash = "sha256-9KRfRRAIyGzk6TQtWTH9ichVP506tugBLadTPp/lwkk=";
+      url = "https://download.jetbrains.com/idea/ideaIU-2026.2.3-aarch64.dmg";
+      hash = "sha256-qsPNxthEG5QFJHP+43qWeSQqNvSfYP3ObM6qPnrUbjM=";
     };
   };
   # update-script-end: urls
@@ -41,8 +41,8 @@ jetbrains.mkJetBrainsProduct {
   productShort = "IDEA";
 
   # update-script-start: version
-  version = "2026.2.2";
-  buildNumber = "262.10315.125";
+  version = "2026.2.3";
+  buildNumber = "262.10968.63";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
```
