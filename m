From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sat, 22 Aug 2026 11:59:48 +0000
Message-ID: <547171.rc3835979518@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821129887@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821129887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3835979518
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                    run_prompt(config, prompt, prompt_dir / prompt.name)
> +            else:
> +                print(f"- Skipping '{prompt.name}'")
> +
> +        for entry in order:
> +            in_dir = temp / "generators" / entry / "in"
> +            os.makedirs(in_dir)
> +

Fresh day, fresh mind. I think I have an idea of how to solve it while introducing the minimum amount of complexity (in particular, no rollbacks are necessary).

The backends would need to store additional metadata for each secret. The metadata should be treated as an opaque blob by the backends (but would contain a tiny bit of JSON). The backends would be free to encrypt the metadata, although this wouldn't be necessary for 99% of use-cases. We'd introduce a `set-meta` script (or perhaps merge this with `set`, but who knows) each backend *has* to implement. Moreover, we'd change `exists` to `get-meta` (a non existent file would return `null`). 

(hmm, now that I think about it, repurposing the `exists` command might not work, as `exists` works on a per-file basis while the metadata exists on a per-secret basis; I guess 2 new scripts is the worst case scenario).

Each secret version would have some unique ID associated with it (could be some UUID or whatever, the details don't matter). By "secret version" I mean "concrete instantiation of the secret on disk". The metadata for a file contains the IDs of every concrete dependency that went into it, together with its own ID. When running `generate`, the CLI would first topo-sort each file (as dictated by the dependency graph), then go through them one-by-one. 

A secret would get a new random ID whenever it is regenerated (or imported from an external directory with `--set`). While traversing the aforementioned topo-sorted list, we regenerate a secret if either of the following holds:
- the up-to-date list of dependencies (together with their IDs!) does not match the one saved in the metadata. This would detect added or removed edges, but would also detect new versions of the dependencies (perhaps new versions that got created in a previous run of the CLI, one that crashed!).
- `--set` or `--generate` got passed for the generator in question.

In particular, `set-meta` would only be called after everything else is done, meaning that a crash will simply make us redo the step we stopped at (and everything thereafter).

I'll try thinking about this more and bringing it up during the new meetup. Curious if you have any thoughts about the idea.
