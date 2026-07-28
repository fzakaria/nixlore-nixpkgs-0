From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: may not send notifications on macos due to being unsigned
Date: Tue, 28 Jul 2026 18:24:58 +0000
Message-ID: <545211.c5108127465@nixpkgs.nixlore.dev>
In-Reply-To: <545211@nixpkgs.nixlore.dev>
References: <545211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545211#issuecomment-5108127465
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darn, I submitted a long-ish comment explaining the PR (for posterity), but somehow it seems to have been lost forever.

In short:

- for macOS permissions to work properly, the app bundle must be in a fairly strict structure. Upstream does this here: <https://github.com/wezterm/wezterm/blob/76b606ec597a3c0263fa60321548637451c0a547/ci/deploy.sh#L31>. In this case I think creating and moving binaries into `Contents/MacOS/` was the key part; the `Info.plist` is also required (and was already present here).
    - that script does enough other stuff that it didn't seem prudent to try to reuse in nixpkgs, but opinions may vary
- once that structure is established, for certain permissions the app bundle itself must also be codesigned
    - (rust) binaries built via nixpkgs are automatically ad-hoc signed by the linker, which is great, but this doesn't apply t the rest of the bundle
- I was wrong about having to run from the app bundle (at least in this case), notifications seem to work fine from `result/bin/wezterm`; however I still think that running from `open -W Foo.app` is sometimes a useful debugging step
