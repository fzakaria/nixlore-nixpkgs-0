From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: Add version regression checks + fix regressions
Date: Fri, 14 Nov 2025 18:29:59 +0000
Message-ID: <461637.c3534034801@nixpkgs.nixlore.dev>
In-Reply-To: <461637@nixpkgs.nixlore.dev>
References: <461637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637#issuecomment-3534034801
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the post-regression report from nixos-unstable @ c5ae371f1a6a7fd27823bc500d9390b38c05fa55:

 - https://gist.github.com/samueldr/a18d8efaccebbb9b3c685e11d6fa8fc4

* * *

See also the "complete" pre-regression comparison:

 - https://gist.github.com/samueldr/527862bb1929f8d06a1ca59c84e5bfdd

This is rendered with the pre-regression package set.
```
 $ git checkout 109b9812728b3b25888771a038149f3a229cfe3d^ -- pkgs/top-level/ruby-packages.nix
```
* * *

These reports were made by preventing the regression check from being effective.
```diff
diff --git i/maintainers/scripts/update-ruby-packages.checks.nix w/maintainers/scripts/update-ruby-packages.checks.nix
index 2a43fee845bb..d1d2161a0b36 100644
--- i/maintainers/scripts/update-ruby-packages.checks.nix
+++ w/maintainers/scripts/update-ruby-packages.checks.nix
@@ -174,7 +174,7 @@ let
     <!-- --------------- End ----------------- -->
   '';
 in
-if (length failedChecks) > 0 then
+if false && (length failedChecks) > 0 then
   # Fail the update script via `abort` on checks failure.
   builtins.abort ''
     ${"\n"}Gem upgrade aborted with the following failures:
```
