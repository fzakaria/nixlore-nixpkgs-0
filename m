From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf1: move to live src on sourceforge
Date: Mon, 22 Dec 2025 13:36:43 +0000
Message-ID: <473054.c3682122747@nixpkgs.nixlore.dev>
In-Reply-To: <473054@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054#issuecomment-3682122747
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry! I copy pasted the link from the other polar PR, and I think I messed up and ran:

```
nix-build --expr 'with import $wrongcheckout {config.allowUnfree = true;}; polar-bookshelf' --substituters ""
```

when I should have run 

```
nix-build --expr 'with import $rightcheckout {config.allowUnfree = true;}; polar-bookshelf1' --substituters ""
```

Thanks for catching it, and I've pushed a fix. They don't have the version from nixpkgs, so I pointed at the earlier version. It fetches and builds for me
