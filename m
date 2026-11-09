From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] garage_1: mark as eol, nixos/garage: improve and fix option descriptions
Date: Mon, 09 Nov 2026 09:26:15 +0000
Message-ID: <582016.c6736618128@nixpkgs.nixlore.dev>
In-Reply-To: <582016@nixpkgs.nixlore.dev>
References: <582016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582016#issuecomment-6736618128
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused minor eval failure on `garage.tests`:

```
$ nix build --no-link -f. garage.tests
evaluation warning: 'garage' has been an alias for 'garage_1'.
error:
       … while calling the 'warn' builtin

       error: attribute 'garage_1' missing
       at pkgs/tools/filesystems/garage/default.nix:91:17:
           90|       passthru = {
           91|         tests = nixosTests."garage_${lib.versions.major version}";
             |                 ^
           92|         updateScript = nix-update-script {
       Did you mean garage_2?
```

Can you check if it needs more reference removals?
