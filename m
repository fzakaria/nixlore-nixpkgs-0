From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Fri, 21 Aug 2026 10:04:46 +0000
Message-ID: <553241.c5368440775@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#issuecomment-5368440775
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with the following it seem to work:
```diff
diff --git i/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix w/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
index 495a81336bbb..85402d576699 100644
--- i/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
+++ w/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
@@ -60,9 +60,13 @@
     '';
     installFlags = [ "localedir=$out/share/locale" ];
 
+    nativeInstallCheckInputs = [ ];
+
     # Requires a full autoreconf run, but this doesn't work on macos
     # Somehow causes segmentation faults when running the tests
-    meta.broken = stdenv.hostPlatform.isDarwin;
+    meta = old.meta // {
+      broken = stdenv.hostPlatform.isDarwin;
+    };
   }),
 }:
 
```
```sh
nom build --impure --expr '
  with (import ./. { config.allowUnfree = true; system = builtins.currentSystem; });
    vscode-with-extensions.override {
      vscodeExtensions = with vscode-extensions; [ ocamlpro.superbol jacqueslucke.gcov-viewer ];
    }
'
```
```console
$ ls _superbol/lsp-cache
╭───┬─────────────────────┬──────┬─────────┬────────────────╮
│ # │        name         │ type │  size   │    modified    │
├───┼─────────────────────┼──────┼─────────┼────────────────┤
│ 0 │ _superbol/lsp-cache │ file │ 45.5 kB │ 36 seconds ago │
╰───┴─────────────────────┴──────┴─────────┴────────────────╯
```
https://github.com/user-attachments/assets/4562f00e-7ebc-497f-a68a-d774f3b9d23b
