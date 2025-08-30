From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sat, 30 Aug 2025 20:01:36 +0000
Message-ID: <438686.rc2312084929@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312077766@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312077766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312084929
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,17 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
> -Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> +## Review and Merge conventions
> +
> +Comments on Pull Requests are considered non-blocking by default.
> +Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type.
> +All suggestions for change, blocking or not, should be responded to before merge.
> +
> +Pull requests should not be squash-merged, as this discards information including detail from commit messages and authorship.

> I wonder if this should be a ["MUST NOT"](https://datatracker.ietf.org/doc/html/rfc2119#section-2), or would we do this in https://github.com/NixOS/org/issues/135?

Yes, I would not like to make this stricter here, before having some kind of agreement in that discussion - and that's certainly not the case.

Also note that as long as some development branches still don't use a merge queue, it's technically still possible to squash merge. But even when that's technically not possible via the UI anymore, I think the hint here about "squashing" in general is valuable. Squashing in general destroys stuff, no matter whether that's at merge or via direct push to the PR. Of course, that's only about "squash everything in one commit all the time", not about squashing fixups etc.

---

In terms of signatures: I removed their mention on purpose, because it's hard to say "squash merging is bad, because it destroys signatures".. and then go on to encourage committers to push to contributors PRs, which *also destroys signatures!*.

(At least it destroys the original signatures, but if the committer signs their commits it adds new signatures as well. So not too bad, imho.)

But still, I find it hard to argue along those lines.
