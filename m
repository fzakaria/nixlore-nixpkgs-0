From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit subtests and fetching with `leaveDotGit = true` fails if Git has `withBreakingChanges = true`
Date: Thu, 12 Nov 2026 13:54:46 +0000
Message-ID: <571319.c6825530595@nixpkgs.nixlore.dev>
In-Reply-To: <571319@nixpkgs.nixlore.dev>
References: <571319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571319#issuecomment-6825530595
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging Git maintainers, as I think how we resolve this issue warrants some discussion: @andir, @balsoft, @kashw2, @philiptaron, @pyrox0, @wmertens, @zivarah.

(If there's any sort of maintainer / team for fetchgit, or fetchers in general, please let me know!)

The changes coming in Git v3, and present in v2 when compiled with `withBreakingChanges = true`, include a change to the default storage format inside the `.git` directory from "files" to "reftable". That currently breaks `fetchgit` derivations using `leaveDotGit = true` or the options that imply it (`deepClone` or `fetchTags`).

There are a few things we could do about that. I've enumerated the options below, and I'm keen to get others' opinions.

- Set `init.defaultRefFormat = files` in the Git config used within `fetchgit`. That's the simplest solution, and with my limited testing, gets the derivations building and doesn't result in any FOD hash changes. I'm not a massive fan of this: it means we're pinning ourselves to function that the upstream Git project is actively moving away from.

- Rewrite the `make_deterministic_repo` functions in fetchgit to be able to handle reftable-based Git directories. This will mean a change to the FOD hash anywhere we're using `leaveDotGit`. I have to assume this is technically possible, but I don't know how difficult it will be.

- Deprecate and eventually remove `leaveDotGit`, or at least `leaveDotGit` without removing `.git` before the hash is calculated.  There are at least some packages in Nixpkgs that rely on the current behaviour, and it's clearly going to be a breaking change for downstream users of Nixpkgs too.

   Nonetheless, this is my preferred option. We already document that people using `leaveDotGit` ought to delete `.git` in `postFetch`, plus it seems the safest and least fragile long-term approach. We can also use the `init.defaultRefFormat` approach here as an interim measure, since it'll be only required during the deprecation phase rather than being a maintenance burden indefinitely.

Proposed deprecation plan for the third option
1. Add new arguments to `fetchgit`:
    - `cleanDotGit`: this provides a standard way to implement the recommendation we already make of deleting any `.git` files or directories at the end of the `postFetch` phase, and notably can be trivially checked for at eval time.  Defaults to false.
    - `refFormat`: this sets the value of `init.defaultRefStorageFormat` in the Git config used by the fetcher. It'll default to `files` if `leaveDotGit` is true and `cleanDotGit` is false, and to unset (i.e. the Git default) otherwise.
    - `makeDeterministic`: this controls whether `make_deterministic_repo` is called, and defaults to `!cleanDotGit` (i.e. the current behaviour remains unchanged until someone sets `cleanDotGit`).
2. Add a clear error (ideally eval time, possibly build time) if we attempt to call `make_deterministic_repo` on a `.git` directory that uses reftables.
3. Review packages that use `leaveDotGit` in Nixpkgs: If they remove `.git` directories in the `postFetch` stage, replace that with `cleanDotGit`, and confirm the FOD hashes don't change. Set `refFormat` and/or `makeDeterministic` as required if they do.
4. Add eval-time warnings if (a) `leaveDotGit` is true, and (b) either `refFormat` is `files`, `makeDeterministic` is true, or `cleanDotGit` is false.
5. Review packages that use `leaveDotGit` in Nixpkgs and clean up any eval-time warnings. That'll require working out why they need `cleanDotGit = false`, `refFormat = "files"` and/or `makeDeterministic = false`, and fixing that.
6. After at least a full release cycle, to give downstream consumers a chance to see release notes and eval-time warnings, retire the new arguments and remove `make_deterministic_repo`. `leaveDotGit` will remain, but only leaving `.git` in place for the duration of `postFetch`.
7. (Optional, probably with a more detailed deprecation process) Remove `leaveDotGit` entirely: `.git` always stays in place for the `postFetch` phase and is always removed afterwards.

As I say, I have a preferred approach here, but I'd be very interested to hear others' thoughts on how to resolve this. If there's anyone else who might be relevant to involve in the decisions here, I'd be very happy to pull them in too.
