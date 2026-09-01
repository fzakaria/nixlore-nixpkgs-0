From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.40.02 -> 6.40.04
Date: Tue, 01 Sep 2026 07:16:01 +0000
Message-ID: <558633.c5490315680@nixpkgs.nixlore.dev>
In-Reply-To: <558633@nixpkgs.nixlore.dev>
References: <558633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558633#issuecomment-5490315680
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Sorry it's my fault: I updated to 6.40.04 too early, while the binaries on our website were still pointing to http://root.cern.ch/download/root_v6.40.02.source.tar.gz:

```
nix hash convert --hash-algo sha256 --to sri "$(sha256sum root_v6.40.02.source.tar.gz | cut -d' ' -f1)"
```
Gives:
```
sha256-9jHuvuPb6hKPFBX0t4T16DY3orQxGTvOdfEDhfce/FY=
```
Which is the old wrong hash. So the wrong hash was not for some previous 6.40.04 artifact, but just the previous release.
