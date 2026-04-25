From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sat, 25 Apr 2026 21:16:36 +0000
Message-ID: <506150.c4320574645@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#issuecomment-4320574645
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note for reviewers about the `installPhase`.

Statistically speaking, [packages that `dontUnpack`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+binaryNativeCode+path%3A%2F%5Epkgs%5C%2Fby-name%5C%2F%2F+AND+dontUnpack&type=code) (like this one) refer to `$src` **directly** during `installPhase`.

There's just no other way to locate the fetched binary when nothing is unpacked to the build directory?

And for better clarity, I could explicitly turn off other phases preceding installation:

```nix
dontPatch = true;
dontConfigure = true;
dontBuild = true;
```
