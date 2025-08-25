From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Mon, 25 Aug 2025 15:54:08 +0000
Message-ID: <436570.c3220819893@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3220819893
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For update scripts, it seems worthwhile to insist on them being self-contained: that is, they're not reliant on the user's ambient environment and $PATH to do their job. The use of the double shebang and the `--pure` flag in the `qq` update script seems right to me.

I disagree wrt to `treefmt`, also see the discussion in #433588 and previously in #425068.

> If they are self-contained, in their update step they have their choice of using Nix or Lix

I disagree here, too: These scripts should be *mostly* self-contained, but not regarding `treefmt` and not regarding Nix/Lix either. The user shouldn't have to pull 4 different versions of Nix or Lix to run various update scripts, if *they already have a working implementation on their system*.

> The best option, in my view, is to have a tool which comes from neither Nix nor Lix, is fit for the Nixpkgs update process, and is used across all the update scripts. `nurl -H`, for instance, is super short and quite effective.

I don't know `nurl`, but I fully agree with this part: Whether that's a separate tool or a wrapper script that we build around Lix/Nix that just works doesn't matter to me.
