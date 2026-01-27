From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Tue, 27 Jan 2026 14:01:21 +0000
Message-ID: <478539.rc2732155833@nixpkgs.nixlore.dev>
In-Reply-To: <478539.rc2729262400@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.rc2729262400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2732155833
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

> Why no punctuation after `${warning.errormsg}` like in `withError` above?
> 
> Additionally, why the capitalization for `Continuing anyway`?

Because `errormsg` ends with a dot, since it [comes from](https://github.com/tweag/nixpkgs/blob/rfc127/pkgs/stdenv/generic/problems.nix#L483) the problems `message`, which is [specified by the RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md?plain=1#L44) to end with a period.

> Also, why not match the format `withError`, which has the trailing newline prior to concatenating `error.remediation` (though I suppose the trailing newline only makes sense if remediation exists)?

To keep the output smaller, since there may be dozens of warnings.

> Lastly, is there a reason to use `errormsg` instead of `msg`, given severity seems to exist apart from the message itself?

That's mainly historical I think, I'll consider changing this!
