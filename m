From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugrep: add optional wrapping with filter utils; add optional `gnugrep` replacement symlinks
Date: Thu, 18 Sep 2025 23:18:29 +0000
Message-ID: <443087.c3309981526@nixpkgs.nixlore.dev>
In-Reply-To: <443087@nixpkgs.nixlore.dev>
References: <443087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443087#issuecomment-3309981526
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Thanks for reviewing. I agree; opt-in would be best.

As far as the implementations, they are harmless as they're opt-in, and seeing as Nix is lazily evaluated, the additions don't have any effect unless enabled (i.e. the optional dependencies won't be evaluated nor built).

As far as why add them in, this is to make the package "complete" feature-wise, ensuring that all "extras" are easily able to be included. This could all be done by the user, but with some hassle.

As far as addressing your question directly (as I understand it). Why use the search "extras"? It's built-in functionality offered by `ugrep` to use for mass searching or scripting for example. I used to use `ripgrep-all`, but now that I've switched from `ripgrep` to `ugrep`, it's something I was looking for, hence why this PR came about. Currently I'm using `overrideAttrs` to do the wrapping to make `ug+` and `ugrep+` "just work"; so this PR is just to expose that in the package itself.

The grep compatibility linking is something I came across when reading the `ugrep` documentation and decided to include it here to expose full functionality for those that need it.

Let me know if you have further questions. Thanks 🙂

@numkem
