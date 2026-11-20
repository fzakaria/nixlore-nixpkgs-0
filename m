From: "TheSast" <TheSast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: refactor EDITOR out of nixos/environment
Date: Fri, 20 Nov 2026 01:57:30 +0000
Message-ID: <463568.c7027961573@nixpkgs.nixlore.dev>
In-Reply-To: <463568@nixpkgs.nixlore.dev>
References: <463568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463568#issuecomment-7027961573
X-GitHub-Login: TheSast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron I have realised that I had removed that part that made this a breaking change in an earlier (squashed) commit.

I was setting the `EDITOR` session variable with `mkOverride 900` instead which could cause conflicts with other editors's `defaultEditor` option, unlike the existing value with `mkDefault`'s `1000` priority.

I may be opening a separate PR after discussion in the matrix development chat, to look into normalising all the `defaultEditor` options via one single breaking change, instead of having this PR be breaking for no particular reason.

I have removed the release note and rebased onto latest and fixed incorrect `defaultText` format.
