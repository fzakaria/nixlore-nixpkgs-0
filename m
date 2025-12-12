From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] haskellPackages.http2-tls: fix eval
Date: Fri, 12 Dec 2025 12:49:54 +0000
Message-ID: <470134.r3571697655@nixpkgs.nixlore.dev>
In-Reply-To: <470134@nixpkgs.nixlore.dev>
References: <470134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470134#pullrequestreview-3571697655
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that this does indeed fix evaluating `haskellPackages.http2-tls`:

```console
$ git switch --detach 9b2c8bd859d6565308cda0c80e31ea03bc931090^
HEAD is now at ee4bd40f987c Merge staging-next-25.11 into staging-25.11
$ nix --extra-experimental-features 'nix-command flakes' eval .#haskellPackages.http2-tls
«error: attribute 'tls_2_1_12' missing»
$ git switch --detach 9b2c8bd859d6565308cda0c80e31ea03bc931090
Previous HEAD position was ee4bd40f987c Merge staging-next-25.11 into staging-25.11
HEAD is now at 9b2c8bd859d6 haskellPackages.http2-tls: fix eval
$ nix --extra-experimental-features 'nix-command flakes' eval .#haskellPackages.http2-tls
«derivation /nix/store/7rmxf45bk7wnp94ily4v2s4q2dj3w2db-http2-tls-0.5.1.drv»
$
```

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
