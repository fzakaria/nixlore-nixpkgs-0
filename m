From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildPythonPackage: move assertions to `meta.problems` to optimise and expand coverage
Date: Tue, 20 Oct 2026 13:31:52 +0000
Message-ID: <576379.rc4325536269@nixpkgs.nixlore.dev>
In-Reply-To: <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
References: <576379@nixpkgs.nixlore.dev> <576379.patch.d11b0ac1c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576379#discussion_r4325536269
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -475,6 +481,39 @@ lib.extendMkDerivation {
> [...]
> +                    (n: ''
> +                      - ${n}${
> +                        let
> +                          pos = if attrs.${n} or null != [ ] then unsafeGetAttrPos n attrs else null;
> +                        in
> +                        if pos != null then " at ${pos.file}:${toString pos.line}" else ""
> +                      }
> +                    '')

This is _fine_, but it feels very optimized for compactness rather than readability:
- The indented string is hiding the (important) trailing `\n` after each list item
- Logic & bindings within a `${}` interpolation makes things hard to follow

How about something like:
```nix
(
  n:
  let
    pos = if attrs.${n} or null != [ ] then unsafeGetAttrPos n attrs else null;
    posString = if pos == null then "" else " at ${pos.file}:${toString pos.line}";
  in
  "- ${n}${posString}\n"
)
```
?
