From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: Declare runtime dependencies
Date: Thu, 16 Jul 2026 22:43:40 +0000
Message-ID: <500949.r4718215664@nixpkgs.nixlore.dev>
In-Reply-To: <500949@nixpkgs.nixlore.dev>
References: <500949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500949#pullrequestreview-4718215664
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(For context: I've just adopted this package as it was unmaintained and I’m currently going through open PRs.)

I gave this idea some thought today. A few random bits, hope this helps:

- First off, I agree with @pbsds. Adding to `propagatedBuildInputs` isn’t really all that useful for this package except for Nix shells. I’d wrap instead.
- For Git, we should also wrap. I’d suggest using `gitMinimal` here to reduce the closure size. See the pre-commit derivation for reference. One could argue that prek is a manager for Git hooks, so that already kind of establishes an expectation that Git is required, but on the other hand, prek/pre-commit are also often simply run manually in CI, so I do think it makes sense to add `gitMinimal` as a fallback as it's also required for manually running hooks.
- I understand why prek-downloaded binaries like Python and uv can be problematic, but at least for language runtimes / compilers, I don’t think providing them by adding them to `PATH` via a wrapper on the nixpkgs end is the right choice here:
  - The current solution breaks when setting a specific `language_version` / `default_language_version` for a hook. Some of the necessary `language`-`language_version` combinations may not even be provided by nixpkgs anymore (e.g., the Python version that is going EOL in the current stable release). Adding all versions of a toolchain currently available in nixpkgs also doesn’t seem like a good solution. I’d argue that consistent failure is somewhat less surprising than failure for some `language_version`s only.
  - I’d be open to adding only uv, but that would only solve half the problem, I guess.
  - Tbh I would find it reasonable to expect the user to either provide the necessary tools on `PATH` (at least for language runtimes / compilers) or use something like nix-ld on NixOS. We also cannot automatically support every binary downloaded via language-specific package managers (e.g. Ruff installed via pip).
- (Also note that language-specific packages install/download binaries themselves from time to time. One prominent example is [Ruff](https://github.com/astral-sh/ruff-pre-commit). So we cannot completely avoid the problem of NixOS-incompatible binaries, unfortunately.)
