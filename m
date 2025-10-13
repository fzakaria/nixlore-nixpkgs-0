From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bc-decaf
Date: Mon, 13 Oct 2025 18:11:36 +0000
Message-ID: <450092.c3398569049@nixpkgs.nixlore.dev>
In-Reply-To: <450092@nixpkgs.nixlore.dev>
References: <450092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450092#issuecomment-3398569049
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I (on `25.11pre875086.0b4defa25843 (Xantusia)`) actually cannot build `bc-decaf`, as it has been refactored several days ago by #444603. It is now called via `linphonePackages.bc-decaf`.
```Nix
error:
       … while evaluating a branch condition
         at /home/necoarc/nixpkgs/pkgs/top-level/aliases.nix:27:5:
           26|     alias:
           27|     if alias.recurseForDerivations or false then
             |     ^
           28|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … while calling the 'throw' builtin
         at /home/necoarc/nixpkgs/pkgs/top-level/aliases.nix:522:14:
          521|   bazel_6 = throw "bazel_6 has been removed as it will be EOL by the release of Nixpkgs 25.11"; # Added 2025-08-19
          522|   bc-decaf = throw "'bc-decaf' has been moved to 'linphonePackages.bc-decaf'"; # Added 2025-09-20
             |              ^
          523|   bc-soci = throw "'bc-soci' has been moved to 'linphonePackages.bc-soci'"; # Added 2025-09-20

       error: 'bc-decaf' has been moved to 'linphonePackages.bc-decaf'
```
The refactoring also addressed the CMake build failure, as it builds for me just fine:
```Nix
this path will be fetched (0.11 MiB download, 0.45 MiB unpacked):
  /nix/store/lsyaaplgqcr8sxdncxrnl3vxly3ghqy2-bc-decaf-1.0.2-unstable-2025-06-25
copying path '/nix/store/lsyaaplgqcr8sxdncxrnl3vxly3ghqy2-bc-decaf-1.0.2-unstable-2025-06-25' from 'https://cache.nixos.org'...
/nix/store/lsyaaplgqcr8sxdncxrnl3vxly3ghqy2-bc-decaf-1.0.2-unstable-2025-06-25
```
