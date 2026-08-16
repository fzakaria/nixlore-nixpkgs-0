From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable AV1 hw decoder on aarch64
Date: Sun, 16 Aug 2026 17:27:09 +0000
Message-ID: <537726.r4946771311@nixpkgs.nixlore.dev>
In-Reply-To: <537726@nixpkgs.nixlore.dev>
References: <537726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537726#pullrequestreview-4946771311
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that using LLMs to summarize your changes for the pull request template also requires a disclosure:

> #### [Transparency](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency)
> [...] Pull request summaries and review comments must be disclosed separately to commits.

With that out of the way:

Just like previously stated in https://github.com/NixOS/nixpkgs/pull/380546#pullrequestreview-2926090978 I have no `aarch64-linux` hardware to test this. If you want this merged then I need you to also manually test and validate all 3 versions of `electron-source`.

Since you used `chrome://gpu` and `chrome://media-internals` for `chromium`, you could let `electron` open the same internal pages by passing them as argument, like you can do with `chromium`:

~~~shellSession
$ nix-build -A electron-source
/nix/store/[...]-electron-41.10.3
/nix/store/[...]-electron-42.7.1
/nix/store/[...]-electron-43.2.0

$ /nix/store/[...]-electron-41.10.3/bin/electron chrome://gpu
...

$ /nix/store/[...]-electron-41.10.3/bin/electron chrome://media-internals
...

$ /nix/store/[...]-electron-42.7.1/bin/electron chrome://gpu
...

# and so on
~~~
