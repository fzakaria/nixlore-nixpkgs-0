From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.3.2 -> 4.4.0, biblesync 2.1.0 -> 2.2.0
Date: Fri, 07 Aug 2026 14:17:16 +0000
Message-ID: <548658.rc3736387075@nixpkgs.nixlore.dev>
In-Reply-To: <548658.rc3730857601@nixpkgs.nixlore.dev>
References: <548658@nixpkgs.nixlore.dev> <548658.rc3730857601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548658#discussion_r3736387075
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biblesync/package.nix b/pkgs/by-name/bi/biblesync/package.nix
> @@ -49,6 +40,5 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = lib.licenses.publicDomain;
>      maintainers = [ ];
> -    platforms = lib.platforms.linux;

```
nix-repl> biblesync.meta.platforms
error:
       … while evaluating the attribute 'meta.platforms'
         at /home/pbsds/repos/nixpkgs/prs/pr-548658/pkgs/stdenv/generic/make-derivation.nix:1064:17:
         1063|         inherit passthru overrideAttrs;
         1064|         inherit meta;
             |                 ^
         1065|       }

       error: attribute 'platforms' missing
       at «string»:1:1:
            1| biblesync.meta.platforms
             | ^
```

without platforms it won't be built by hydra
