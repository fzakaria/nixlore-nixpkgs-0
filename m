From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils-coreutils: 0.8.0 package size 100x larger
Date: Tue, 07 Apr 2026 19:23:11 +0000
Message-ID: <507675.c4201631382@nixpkgs.nixlore.dev>
In-Reply-To: <507675@nixpkgs.nixlore.dev>
References: <507675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507675#issuecomment-4201631382
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce.
```
> nom build -f. uutils-coreutils
Finished at 15:20:59 after 1s
> ls -li result/bin
total 1503360
750793 -r-xr-xr-x 109 root root 14253632 Dec 31  1969  'uutils-['
750793 -r-xr-xr-x 109 root root 14253632 Dec 31  1969  uutils-arch
750793 -r-xr-xr-x 109 root root 14253632 Dec 31  1969  uutils-b2sum
750793 -r-xr-xr-x 109 root root 14253632 Dec 31  1969  uutils-base32
...
```
And
```
> nom build -f. uutils-coreutils-noprefix
Finished at 15:22:12 after 20s
> ls -li result/bin
total 1503360
749799 -r-xr-xr-x 109 root root 14253632 Dec 31  1969  '['
749799 -r-xr-xr-x 109 root root 14253632 Dec 31  1969  arch
749799 -r-xr-xr-x 109 root root 14253632 Dec 31  1969  b2sum
749799 -r-xr-xr-x 109 root root 14253632 Dec 31  1969  base32
...
```
