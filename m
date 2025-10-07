From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Tue, 07 Oct 2025 14:17:47 +0000
Message-ID: <449123.c3377114846@nixpkgs.nixlore.dev>
In-Reply-To: <449123@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#issuecomment-3377114846
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Beyond establishing builtins prefix conventions, this proposal should decide whether to add more attributes to the prelude or discourage existing ones.
>
> This is certainly out of scope for Nixpkgs. This needs to be done in Nix - and also Lix. Before any of that could be relevant for Nixpkgs, that would take a few years, because we keep compatibility here.

I agree that discussing adding new things to the prelude is out of scope for a Nixpkgs issue, but whether we want to encourage or discourage specific uses of the prelude is definitely in scope for this issue. E.g. do we want to encourage using `fromTOML` without a `builtins.` prefix when that is inconsistent with `builtins.fromJSON`?

With nixpkgs' compatibility in mind, we should also note that any decisions to add to the prelude would mean the nixd (libnixf) implementation needs to change to support an explicit list, version pinning, or similar. Currently it extracts the list automatically from nix's C++.

Given the prelude hasn't changed in a long time (thanks @eclairevoyant for confirming), I assume the nix team(s) would now prefer to avoid adding new names to it. But that _is_ an assumption.

If we wanted to discourage _specific_ prelude usage (e.g. `fromTOML`), we'd also need libnixf to support an explicit list, or a list of specific exclusions (e.g. `--exclude-prelude`).

I guess `--exclude-prelude` could also handle the scenario where something new is added to the prelude, assuming we notice when bumping the ci-pinned nixpkgs.

> With that implementation in mind, it makes no sense to discuss or commit a written rule that is different to that and would be superseded in a matter of days or weeks.

Agreed, I don't think we should merge verbose and prescriptive documentation here when we can enforce it automatically. At the most, I'd expect the docs to say something brief like: 

```md
:::{.note}
Some builtins can be access directly, without typing `builtins.`.
Nixpkgs enforces this style automatically in `treefmt`.
:::
```

Although this PR isn't just about its actual changes, it also servs as a discussion thread to talk about the broarder issue. Maybe an issue would've been better for that, but we're here now with relevant parties already pinged.
