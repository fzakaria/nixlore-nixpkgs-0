From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [perl-updates] Fix cross compilations of perl and modules required for nixos-container
Date: Thu, 16 Oct 2025 09:30:54 +0000
Message-ID: <452218.c3410000048@nixpkgs.nixlore.dev>
In-Reply-To: <452218@nixpkgs.nixlore.dev>
References: <452218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452218#issuecomment-3410000048
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp Added couple more commits (1 could be squashed -- I little improve VSTRING handling in my patch)

Also fixed a bug:
```
   ... {
       patches = [ ... ];
      } // optionalAttrs isCross {
        patches = [...];
      }
```
cause  main patchset was shadowed, and fully replaced, then our cross.patch didn't applied as well.
See last commit for fix
