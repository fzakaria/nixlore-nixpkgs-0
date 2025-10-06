From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Mon, 06 Oct 2025 20:55:24 +0000
Message-ID: <449123.rc2408526554@nixpkgs.nixlore.dev>
In-Reply-To: <449123.rc2406052818@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev> <449123.rc2406052818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#discussion_r2408526554
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -683,6 +661,15 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> - `map`
> - `null`
> - `placeholder`
> - `removeAttrs`
> - `scopedImport`
> - `throw`
> - `toString`
> - `true` |

> This isn't the correct use builtins list. Here's what I get:
>
> Save this as `t.nix`:
>
> ```
> builtins.attrNames (removeAttrs builtins [ "abort" "baseNameOf" "break" "derivation" "derivationStrict" "dirOf" "false" "fetchGit" "fetchMercurial" "fetchTarball" "fetchTree" "fromTOML" "import" "isNull" "map" "null" "placeholder" "removeAttrs" "scopedImport" "throw" "toString" "true" ])
> ```
>
> [...]
>
> Maybe I misunderstood your table, though.

Yes, sorry for the confusing placeholder template and not providing any real explanations.

The idea was to declare which prelude attributes go into the "Use `builtins`" or "Omit `builtins`" category. For example, if `true` is preferred over `builtins.true`, then `true` would be added to the "Omit `builtins`" category and would be removed from "Use `builtins`":

| Use `builtins` | Omit `builtins` |
|----------------|-----------------|
|                |
- `true` |

For conciseness, the table should only focus on prelude attributes and ignore the other builtins that require the `builtins` prefix. With that in mind, feel free to propose better table formats.

Currently, both categories contain all prelude attributes to make it easier to remove them from each category later on.

See https://github.com/NixOS/nixpkgs/pull/449123#issuecomment-3375873224 for a real table example.
