From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: Add runtime dependencies
Date: Thu, 28 May 2026 06:15:20 +0000
Message-ID: <524707.c4561294532@nixpkgs.nixlore.dev>
In-Reply-To: <524707@nixpkgs.nixlore.dev>
References: <524707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524707#issuecomment-4561294532
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't think it would be worth having an extra wrapper for renovate in nixpkgs.
You could wrap it yourself like this:
```nix
pkgs.runCommand "renovate-wrapped" { nativeBuildInputs = [ pkgs.makeWrapper ]; } ''
  makeWrapper ${lib.getExe pkgs.renovate} $out/bin/renovate \
    --prefix PATH : ${lib.makeBinPath [ pkgs.nodejs_24 pkgs.pnpm_10 ]}
''
```
