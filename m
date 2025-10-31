From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] config.{allow,block}listedLicenses: fixups
Date: Fri, 31 Oct 2025 19:23:43 +0000
Message-ID: <457038.c3474599126@nixpkgs.nixlore.dev>
In-Reply-To: <457038@nixpkgs.nixlore.dev>
References: <457038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457038#issuecomment-3474599126
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `mkRenamedOptionModuleWith` won't work here because we can only use `types.raw`, which prevents merging, so both options (`allowlistedLicenses` and `whitelistedLicenses` or `blocklistedLicenses` and `blacklistedLicenses`) providing the default of `[ ]` causes and evaluation error:

```console
       error: The option `allowlistedLicenses' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/ys7j7kdp249w2mcbxcppnmna01vq7693-source/pkgs/top-level/config.nix': [ ]
       - In `nixpkgs.config': [ ]
```

I'm closing this PR and introducing another which reverts this change entirely.
