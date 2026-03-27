From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-cli: rename from lnreader
Date: Fri, 27 Mar 2026 19:32:18 +0000
Message-ID: <499254.rc3002828158@nixpkgs.nixlore.dev>
In-Reply-To: <499254.patch.8aa691bf3d12@nixpkgs.nixlore.dev>
References: <499254@nixpkgs.nixlore.dev> <499254.patch.8aa691bf3d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499254#discussion_r3002828158
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1228,6 +1228,7 @@ mapAliases {
>    llvmPackages_15 = throw "llvmPackages_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
>    llvmPackages_16 = throw "llvmPackages_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
>    llvmPackages_17 = throw "llvmPackages_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
> +  lnreader = throw "'lnreader' has been renamed to 'pdf-cli'"; # Added 2026-03-18

```suggestion
  lnreader = warnAlias "'lnreader' has been renamed to 'pdf-cli'" pdf-cli; # Added 2026-03-18
```

the idiom is to commit this as `warnAlias` and then there's a script that's run periodically to convert these to `throw`s after users have had enough time to migrate their config.
