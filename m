From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Use master to speedup fetch
Date: Mon, 30 Nov 2026 13:58:49 +0000
Message-ID: <594018.c7280651570@nixpkgs.nixlore.dev>
In-Reply-To: <594018@nixpkgs.nixlore.dev>
References: <594018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594018#issuecomment-7280651570
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @me-and what do you think of `-v` instead of `--progress`? I wrote this PR a week after having this issue, and I used both, I just checked my history. `-v` adds some info at the beginning:
> 
> ```
> POST git-upload-pack (297 bytes)
> POST git-upload-pack (gzip 24505 to 12109 bytes)
> ```
> 
> I could also add `--no-tags` but I don't think we use tags much in this repo, right?
> 
> If `-v` has the green light, it would look like this:
> 
> ```shell
> git fetch origin master -v
> 
> # otherwise just
> git fetch origin master
> ```

I don't think adding `-v` provides users with useful information, but including it in the suggested command implies it makes a difference that's relevant, so I wouldn't include that. If there's some specific reason it's useful, that'd be a different matter, but I think it'll just cause confusion.

I think `--no-tags` would be entirely noise: `git` wouldn't try to fetch tags anyway here, because you've told it the only thing you want it to fetch is "master".
