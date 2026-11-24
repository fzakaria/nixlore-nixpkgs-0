From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: update upstream patch, revert rebuild avoidance
Date: Tue, 24 Nov 2026 05:36:38 +0000
Message-ID: <590733.c7123108565@nixpkgs.nixlore.dev>
In-Reply-To: <590733@nixpkgs.nixlore.dev>
References: <590733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590733#issuecomment-7123108565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Different platforms use different bootstrapping sequences.  IIRC for FreeBSD it isn't even completely pure, i.e. some system tools get used during it.  Anyway, evaluation is easy to test and it passes for me:
```
$ nix eval -f. krb5.outPath --argstr system x86_64-freebsd
"/nix/store/picz0is6f3yglwdrxgkn7nn307v3l8xx-krb5-1.22.3"
```
