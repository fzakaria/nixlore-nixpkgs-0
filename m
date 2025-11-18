From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ancient ref in the repo
Date: Tue, 18 Nov 2025 21:39:48 +0000
Message-ID: <462718.c3549551051@nixpkgs.nixlore.dev>
In-Reply-To: <462718@nixpkgs.nixlore.dev>
References: <462718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462718#issuecomment-3549551051
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any method which queries the servers refs.

If you wanna use the git CLI:
```
git ls-remote https://github.com/NixOS/nixpkgs refs/remotes/origin/HEAD
```
Will show you.

An issue with this, if if you try to query the HEAD of the github repo:
```
git ls-remote https://github.com/NixOS/nixpkgs HEAD
```
You will get **two** refs, the correct one, *and* the phony origin.

So if you're using any tooling which hasn't accounted for that, then it will potentially be broken for nixpkgs.
