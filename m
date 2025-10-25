From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: patch out Werror
Date: Sat, 25 Oct 2025 17:13:54 +0000
Message-ID: <451301.c3446910540@nixpkgs.nixlore.dev>
In-Reply-To: <451301@nixpkgs.nixlore.dev>
References: <451301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451301#issuecomment-3446910540
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the belated response! We agreed on the following:

* It’s okay to give people advice on how to improve their next contributions after a PR is already merged, but we think retroactive reviews that ask contributors to do more work after a PR was already merged should be reserved for fundamental concerns about the approach, significant regressions, or procedural failures (e.g. merge of a contribution that violates our documented guidelines).

  We can (and should) revert PRs that cause significant problems if they’re not addressed quickly, but it’s frustrating for contributors to get through the review process and then be expected to do more work for minor issues. When there are concerns to be raised, we think it’s better for them to be addressed primarily to the person who reviewed and took responsibility for merging a change.

* Where compiler warnings identify real issues, we strongly prefer fixing them upstream to minimize future maintenance burden. We recognize that this is not always easy, though, and that working around them downstream with flags is sometimes necessary.

* There is a genuine question of maintenance burden in how we handle these flags, so we think it’s an acceptable matter for review and don’t consider it a purely stylistic manner. (In the case of this flag, however, it’s not clear that patching out `-Werror` reduces maintenance burden over the previous approach; see below for details.)

* However, if people desire consistency as to the method used to disabling errors, it’s generally best to open a PR to the contributor documentation to get consensus on the best approach so that we can have a standard for contributors and reviewers to reference. We can make a team judgement call on such PRs if necessary, although of course it’s always best to seek consensus instead.

---

Speaking more for myself here, in this case, it’s not clear that patching out `-Werror` will reduce maintenance burden over using `-Wno-…` or `-Wno-error=…`. The [Clang 20 release notes](https://releases.llvm.org/20.1.0/tools/clang/docs/ReleaseNotes.html) say:

> * The warning `-Wdeprecated-literal-operator` is now on by default, as this is something that WG21 has shown interest in removing from the language.

Generally, when a language feature is deprecated, it first becomes an opt‐in warning, then a default warning, then an error‐by‐default warning, and potentially a hard error in future standard versions.

When it transitions from warning by default to erroring by default, `-Wno-…` and `-Wno-error=…` would keep the build working, but notably patching out `-Werror` wouldn’t: `-Werror` only affects things that warn by default. So, in this case, if the issue is not addressed upstream, and Clang 23 turns it into an error, the same problem would crop back up again unless we disable this warning specifically.

I think the maintenance burden depends on what we expect from upstreams: if we think they’ll fix it before it becomes a hard error, when they upgrade their compiler and run into the `-Werror`, then it won’t require handling again; dealing with it now by disabling `-Werror` is safe, and we wouldn’t end up potentially carrying a list of redundant flags to disable deprecations indefinitely. On the other hand, if we expect them to lag behind, then `-Wno-error=…` or `-Wno-…` will make sure it doesn’t crop back up. Clang 20 came out in March, so any upstream that hasn’t fixed this is at least an LLVM release cycle behind dealing with new warnings.

(We don’t have any immediate team consensus opinion on the ideal way to handle `-Werror`. I personally prefer sticking as close as possible to the upstream warning configuration and doing tightly‐scoped `-Wno-error=…`; Alyssa prefers disabling `-Werror` by default and reserving the granular flags for cases of gradual deprecation like in this PR. But discussing that further would be a community matter on a PR to document a standard approach.)
