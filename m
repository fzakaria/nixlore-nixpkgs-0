From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Tue, 26 May 2026 16:35:40 +0000
Message-ID: <492722.rc3305352271@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297093994@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297093994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3305352271
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -23,6 +23,8 @@
>    no longer sets `programs.pqos-wrapper.enable = true`
>    as the corresponding module has been deleted.
>  
> +- Default substituter URLs and keys for Guix (`services.guix.substituters.urls` and `services.guix.authorizedKeys` respectively) are now set in the module's config, making them of the same priority as user-defined values, and accessing `options.services.guix.substituters.urls.default` is no longer necessary.

> BUT there's still a need to notify the user that this kinda expression is deprecated

I do not think so.  The point of being backward-compatible is that users' old code will keep working.  In addition, I do not see why it is necessary to deprecate the old usage.  We have already update the `example` to encourage the new usage.


---

- That being said, maybe it is better to *not* being backward-compatible because it is brittle to use `default = [ ]` for backward-compatibility: `default = [ ]` may be deleted in a future refactor.  WDYT?
