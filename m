From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Mon, 25 Aug 2025 15:48:08 +0000
Message-ID: <436570.c3220801118@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3220801118
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with Wolfgang's thoughts above.

For update scripts, it seems worthwhile to insist on them being self-contained: that is, they're not reliant on the user's ambient environment and $PATH to do their job. The use of the double shebang and the `--pure` flag in the `qq` update script seems right to me.

https://github.com/NixOS/nixpkgs/blob/45bbb3cb76ba73b1d288c4a9b8e4c8abff7aa48f/pkgs/by-name/qq/qq/update.sh#L1-L2

So the only thing they rely on, then, is that `nix-shell` resolves things on the machine. Both Nix and Lix do this and will not break it.

If they are self-contained, in their update step they have their choice of using Nix or Lix or `nix-generate-sri` (supposing someone made such a tool) or [`nurl`](https://github.com/nix-community/nurl) or what-have-you in order to resolve the hashes. All fine choices. There's no need for consistency here from a practical standpoint, only from a easy-for-others-to-review standpoint. And if we need to do a treewide change to make them all consistent, it's pretty easy to do so.

Now, [previously](https://github.com/NixOS/nixpkgs/pull/421823#issue-3196337015) I called the Nix `--experimental-features nix-command` stuff "ugly as sin" and "an indictment of the Nix feature process". I still think that. I'm *very* open to PRs like this which make update scripts read better. But they do have to work.

The best option, in my view, is to have a tool which comes from neither Nix nor Lix, is fit for the Nixpkgs update process, and is used across all the update scripts. `nurl -H`, for instance, is super short and quite effective.
