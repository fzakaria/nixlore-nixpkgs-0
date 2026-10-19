From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 07:18:40 +0000
Message-ID: <575839.c6261868397@nixpkgs.nixlore.dev>
In-Reply-To: <575839@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#issuecomment-6261868397
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for the detailed review — everything is addressed in the latest push (still one commit).

- `pname` is now `"magpie" + lib.optionalString (!withGui) "-cli"`.
- Dropped the `vendorHash` comment.
- `ldflags` use the `-X=` form.
- Removed the custom `installCheckPhase`; `versionCheckHook` is the only install check now.
- `passthru` is no longer conditional.
- `platforms = with lib.platforms; darwin ++ linux;`
- `all-packages.nix` calls the expression directly: `magpie-cli = callPackage ../by-name/ma/magpie/package.nix { withGui = false; };`

On `replaceVars`: I gave it a try, but the value is this derivation's own store path, and `placeholder "out"` inside `replaceVars` resolves to the helper derivation's output — I got `/nix/store/…-rv.txt/bin/magpie`. So I pass the path through `ldflags` instead:

```nix
"-X=github.com/yetone/magpie/internal/autostart.nixSelf=${placeholder "out"}/bin/magpie"
```

The patch now reads `nixSelf` before falling back to `os.Executable()`, which also removed the `postPatch` entirely.

Checked on x86_64-linux with `nix build --rebuild` for both outputs, `nixpkgs-vet` locally (`Validated successfully`), and `magpie autostart on` writes the wrapper path as expected.

Thanks for the review — it made the expression considerably simpler.
