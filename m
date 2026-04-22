From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: fix build
Date: Wed, 22 Apr 2026 20:08:27 +0000
Message-ID: <512338.c4299570281@nixpkgs.nixlore.dev>
In-Reply-To: <512338@nixpkgs.nixlore.dev>
References: <512338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512338#issuecomment-4299570281
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, to anyone who faces the "missing from lockfile" issue in the future, what I did was simply:
```
rm -rf node_modules package-lock.json
npm install --ignore-scripts --package-lock-only
```
Then get the diff and apply it as a patch.

I should note however, this is something upstream should fix as well imo (since `npm ci` errors out on a clean clone), so you should notify upstream of whatever package you're using.
