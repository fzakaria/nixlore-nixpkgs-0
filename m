From: "RizRiyz" <RizRiyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luvus: init at 0.11.0
Date: Fri, 14 Aug 2026 05:35:00 +0000
Message-ID: <546545.rc3781356266@nixpkgs.nixlore.dev>
In-Reply-To: <546545.rc3777980957@nixpkgs.nixlore.dev>
References: <546545@nixpkgs.nixlore.dev> <546545.rc3777980957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545#discussion_r3781356266
X-GitHub-Login: RizRiyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bohay/package.nix b/pkgs/by-name/bo/bohay/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  cargoHash = "sha256-5EU4HKlX64J6Y9s07oQkCdLBK/B+SXRkLGJOpUC1q4M=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # The test suite spawns real PTYs, `ps`, and child processes and reads $HOME,
> +  # all awkward inside the Nix sandbox; upstream CI runs the full suite on every
> +  # push, so the package build just compiles the release binary.
> +  doCheck = false;

@coolcuber Thanks for the suggestion. Some pure upstream tests can run in isolation, but they are mixed with tests requiring real PTYs, process inspection, Unix sockets, and writable home state. I kept `doCheck = false` rather than maintaining a brittle list of individual tests to skip.

  I added an install check following the nixpkgs [`installCheck` guidance](https://nixos.org/manual/nixpkgs/stable/#ssec-installCheck-phase):

  - Added `versionCheckHook` to `nativeInstallCheckInputs`.
  - Enabled `doInstallCheck`.
  - Verified with `nix-build -A bohay --no-out-link`.

The install check successfully ran the installed wrapped binary and found the expected output:

```
bohay 0.10.1

Assisted-by: OpenAI Codex (GPT-5)
```
The fix is already pushed as commit dc771053de0d. Commit lint, commit checks, manual-file checks, parse, and the first platform build are passing.
