From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 13 Jun 2026 02:15:55 +0000
Message-ID: <520061.rc3407179618@nixpkgs.nixlore.dev>
In-Reply-To: <520061.rc3253340607@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.rc3253340607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3407179618
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -676,9 +676,50 @@ If you do need to create this sort of patch file, one way to do so is with git:
> [...]
> +  jbidwatcher = warnAlias "'jbidwatcher' has been renamed to 'jbidwatcher2'" jbidwatcher2; # Added 2026-05-01
> +
> +  # 26.11 (or later): convert to throw
> +  jbidwatcher = throw "'jbidwatcher' has been removed. Use 'jbidwatcher2' instead."; # Converted to throw 2026-11-01
> +}
> +```
> +
> +**When no replacement exists**, consider adding a `lib.warn` to the package expression for one release before removing it, so users get a heads-up while their system still builds.

In #480338 I abused `meta.knownVulnerabilities` to warn users that a package is unmaintained upstream, and therefore implicitly/potentially vulnerable.

The advice as-is may still be valid if it was re-phrased as _"move your package to `aliases.nix` and add a `lib.warnOnInstantiate`"_ (aside, I think this is preferred to plain `lib.warn`?), because packages only declared via `aliases.nix` aren't evaluated by CI.

That lack of CI coverage is not ideal either, though, so maybe we don't want to encourage that pattern.

We could mention something like:

> if the reason for deprecating relates to a known vulnerabilities, including lack of upstream maintenance, you could consider making users aware via `meta.knownVulnerabilities`.

as an interim solution until `meta.problems` supports package deprecation?
