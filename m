From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacsPackages.wat-mode: switch to `nix-update-script`"
Date: Sat, 08 Aug 2026 17:07:19 +0000
Message-ID: <550498.r4889271503@nixpkgs.nixlore.dev>
In-Reply-To: <550498@nixpkgs.nixlore.dev>
References: <550498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550498#pullrequestreview-4889271503
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

objection:
1. it only works with `emacsPackages.manualPackages.P`, not with shorter `emacsPackages.P`, `nix-update` works with both; might be purely subjective
2. it just gave me the wrong hash:
```diff
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
index e4bb260d14b4..8b22af3dd599 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
@@ -7,13 +7,13 @@

 melpaBuild {
   pname = "wat-mode";
-  version = "0-unstable-2022-07-13";
+  version = "0-unstable-2022-07-12";

   src = fetchFromGitHub {
     owner = "devonsparks";
     repo = "wat-mode";
     rev = "46b4df83e92c585295d659d049560dbf190fe501";
-    hash = "sha256-jV5V3TRY+D3cPSz3yFwVWn9yInhGOYIaUTPEhsOBxto=";
+    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
   };

   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
```
```console
$ nix build -f . --cores 8 -L --keep-going emacsPackages.wat-mode.src
source> structuredAttrs is enabled
source>
source> trying https://github.com/devonsparks/wat-mode/archive/46b4df83e92c585295d659d049560dbf190fe501.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>   0      0   0      0   0      0      0      0                              0
source> 100  64552   0  64552   0      0  47593      0           00:01              0
source> unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/vdyxpcra6kajdi320ml619g72k4bbn9i-source.drv':
         specified: sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=
            got:    sha256-jV5V3TRY+D3cPSz3yFwVWn9yInhGOYIaUTPEhsOBxto=
```
