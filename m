From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Sun, 12 Jul 2026 00:28:44 +0000
Message-ID: <540720.rc3565322600@nixpkgs.nixlore.dev>
In-Reply-To: <540720.patch.8d4947042181@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev> <540720.patch.8d4947042181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#discussion_r3565322600
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -107,6 +107,12 @@
>  - `nim1` and respective aliases have been removed due to entering EOL; please migrate to `nim` or `nim-unwrapped` (nim 2).
>  - `nim-2_0` & `nim-2_2` and respective aliases have been removed; please migrate to `nim` or `nim-unwrapped` (nim 2.2.10).
> 
> +- `buildPythonPackage` and `buildPythonApplication` now uses `meta.problems.unsupportedPython` to mark Python packages with unsupported Python interpreters.
> +  - The `disabled` argument automatically converts to `meta.problems.unsupportedPython` with the default message.
> +  - Overriding the `passthru.disabled` attribute no longer affects such marks.
> +  - `<pkg> ? meta.problems.disabledPython` is now the canonical way to identify if the package uses an incompatible Python interpreter.

Is this an opportunity to choose a better name?
```suggestion
  - `<pkg> ? meta.problems.unsupportedPython` is now the canonical way to identify if the package uses an incompatible Python interpreter.
```
```suggestion
  - `<pkg> ? meta.problems.incompatiblePython` is now the canonical way to identify if the package uses an incompatible Python interpreter.
```
?

Or is this "problem" class more general than just python interpreter version compatibility?
