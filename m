From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 18 Dec 2025 12:40:57 +0000
Message-ID: <463029.c3670097130@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-3670097130
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `nixos-rebuild{-ng}` it is important that we can kill the user activation when the user press `Ctrl+C`. A quickly glance at this PR seems to suggest that this is not true anymore

I updated the error handling so this now works correctly again.

I've created a NixOS test that recreates the situation that this PR is intended to fix (both with and without sudo password). It is a bit messy so probably not fit for inclusion, but can be found at https://github.com/NixOS/nixpkgs/compare/master...raboof:nixpkgs:nixos-rebuild-ng-journalctl-instead-of-pipe-nixos-tests .

I'll keep this on 'draft' for now while I test-drive it on my deployment, but I think this would be a significant improvement of the reliability of nixos-rebuild-ng. The increase in complexity of the implementation seems manageable. I chose to add a seconds `run_wrapper_bg` next to `run_wrapper` instead of having one implementation that could take care of both scenario's, as that would make that one implementation rather hard to follow. Keeping as 'draft' for now to see if any problems show up in practice, but happy to take any feedback.
