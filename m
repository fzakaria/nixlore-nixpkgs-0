From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cgit: nixos-rebuild throwing error: expected a Boolean but found null: null
Date: Wed, 14 Jan 2026 14:52:54 +0000
Message-ID: <478320.c3749935640@nixpkgs.nixlore.dev>
In-Reply-To: <478320@nixpkgs.nixlore.dev>
References: <478320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478320#issuecomment-3749935640
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked and came up with a few test scenarios.

test cases
```console
% nix eval --impure --expr 'builtins.isAttrs ((import ./. {}).nixos [ { config = { boot.isContainer = true; services.cgit."example.com" = { enable = true; scanPath = "/tmp"; gitHttpBackend = { enable = false; }; }; };} ]).toplevel'
should eval

% nix eval --impure --expr 'builtins.isAttrs ((import ./. {}).nixos [ { config = { boot.isContainer = true; services.cgit."example.com" = { enable = true; scanPath = "/tmp"; gitHttpBackend = { enable = true; }; }; };} ]).toplevel'
Failed assertions:
- Misconfigured services.cgit.example.com: When gitHttpBackend.enable is true then gitHttpBackend.checkExportOkFiles must be set, see the documentation for the option for further information.

% nix eval --impure --expr 'builtins.isAttrs ((import ./. {}).nixos [ { config = { boot.isContainer = true; services.cgit."example.com" = { enable = true; scanPath = "/tmp"; gitHttpBackend = { enable = true; checkExportOkFiles = false; }; }; };} ]).toplevel'
true

% nix eval --impure --expr 'builtins.isAttrs ((import ./. {}).nixos [ { config = { boot.isContainer = true; services.cgit."example.com" = { enable = true; scanPath = "/tmp"; gitHttpBackend = { enable = true; checkExportOkFiles = true; }; }; };} ]).toplevel'
Failed assertions:
- Misconfigured services.cgit.example.com: When gitHttpBackend.checkExportOkFiles is true then settings.strict-export must be "git-daemon-export-ok".

% nix eval --impure --expr 'builtins.isAttrs ((import ./. {}).nixos [ { config = { boot.isContainer = true; services.cgit."example.com" = { enable = true; scanPath = "/tmp"; settings.strict-export = "foo"; gitHttpBackend = { enable = true; checkExportOkFiles = true; }; }; };} ]).toplevel'
Failed assertions:
- Misconfigured services.cgit.example.com: When gitHttpBackend.checkExportOkFiles is true then settings.strict-export must be "git-daemon-export-ok".

% nix eval --impure --expr 'builtins.isAttrs ((import ./. {}).nixos [ { config = { boot.isContainer = true; services.cgit."example.com" = { enable = true; scanPath = "/tmp"; settings.strict-export = "git-daemon-export-ok"; gitHttpBackend = { enable = true; checkExportOkFiles = true; }; }; };} ]).toplevel'
true
```
I cannot seem to get this to work reasonably well without it being nullable.
With the default as-is but the type being nullable there is a type errors for the second case, making it a little confusing, but getting the point across to the user that it must be set.
Without any default value the assertions themselves fall apart, though that's most likely my limited knowledge of how to deal with these low-level option details.

With the following changes at least the above test cases work, and the evaluation does not break (since the `!` operator fails on null, so `== false` it is).
However it still is a nullable option which I don't really like either, but this is the best I can come up with right now.

suggested changes
```diff
diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index db0fa913cde4..06137151ae61 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -243,7 +243,7 @@ in
           assertion =
             cfg.enable
             -> cfg.gitHttpBackend.enable
-            -> cfg.gitHttpBackend.checkExportOkFiles
+            -> cfg.gitHttpBackend.checkExportOkFiles == true
             -> (cfg.settings ? strict-export && cfg.settings.strict-export == "git-daemon-export-ok");
           message = "Misconfigured services.cgit.${vhost}: When gitHttpBackend.checkExportOkFiles is true then settings.strict-export must be \"git-daemon-export-ok\".";
         }
@@ -251,7 +251,7 @@ in
           assertion =
             cfg.enable
             -> cfg.gitHttpBackend.enable
-            -> !cfg.gitHttpBackend.checkExportOkFiles
+            -> cfg.gitHttpBackend.checkExportOkFiles == false
             -> cfg.settings ? strict-export
             -> cfg.settings.strict-export == null;
           message = "Misconfigured services.cgit.${vhost}: settings.strict-export is set but the gitHttpBackend is enabled and checkExportOkFiles is false.";
@@ -319,7 +319,7 @@ in
                   GIT_PROJECT_ROOT = gitProjectRoot name cfg;
                   HOME = GIT_PROJECT_ROOT;
                 }
-                // lib.optionalAttrs (!cfg.gitHttpBackend.checkExportOkFiles) {
+                // lib.optionalAttrs (cfg.gitHttpBackend.checkExportOkFiles == false) {
                   GIT_HTTP_EXPORT_ALL = "1";
                 };
                 extraConfig = mkFastcgiPass name cfg;
```
---

@not-my-profile: opinions welcome, ping me if I should open a PR for the above diff
