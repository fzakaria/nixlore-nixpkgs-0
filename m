From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: converge arguments that determines `useFetchGit`
Date: Sun, 16 Nov 2025 07:28:17 +0000
Message-ID: <456226.c3538231225@nixpkgs.nixlore.dev>
In-Reply-To: <456226@nixpkgs.nixlore.dev>
References: <456226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456226#issuecomment-3538231225
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the same implementation is in fetchFromGitLab also. Could you take a look if it's been copy-and-pasted into that fetcher, possibly with small mutations?

`fetchFromGitLab` seems to be a copy-and-paste from an older `fetchFromGitHub` implementation.

> Doesn't have to be fixed in the same PR.

I submitted PR #462034 to provide `fetchFromGitProvider` to serve as the foundation for similar fetchers.
The `fetchFromGitProvider` implementation is much bigger, as it enable dynamic switching between `fetchgit` and `fetchzip` after `<pkg>.overrideAttrs`. (Update: the "after `<pkg>.overrideAttrs`" part is opt out by default for performance consideration.)
It would be easier to review and merge this one first before tackling that one.
