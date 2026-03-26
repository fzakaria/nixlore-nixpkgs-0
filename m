From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `codexia`, `codexia-web`: init at 0.26.0
Date: Thu, 26 Mar 2026 15:14:59 +0000
Message-ID: <502999.r4015137931@nixpkgs.nixlore.dev>
In-Reply-To: <502999@nixpkgs.nixlore.dev>
References: <502999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502999#pullrequestreview-4015137931
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution. 

**Squash the two commits into one.** The `codex` runtime dependency is part of the initial packaging and should not be a separate commit.

## Structure: single `package.nix` with a `webOnly` flag

I looked into the upstream architecture - the two packages differ only by feature flags and a handful of build inputs/hooks. The current `package-set.nix` structure is more complex than necessary for this relationship. Here is what I'd suggest changing before merging.

Rather than `package-set.nix` + `package.nix` + `web-package.nix`, a single parameterised `package.nix` is cleaner here. Something like:

```nix
# pkgs/by-name/co/codexia/package.nix
{
  ...
  webOnly ? false,   # if true: headless web server, no Tauri/WebKit
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "codexia";
  version = "0.26.0";

  buildNoDefaultFeatures = webOnly;
  buildFeatures = lib.optionals webOnly [ "web" ];

  nativeBuildInputs = [
    bun jq makeWrapper moreutils nodejs_22 pkg-config
  ]
  ++ lib.optionals (!webOnly) [ cargo-tauri.hook ]
  ++ lib.optionals (stdenv.hostPlatform.isLinux && !webOnly) [ wrapGAppsHook3 ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
    [ dbus openssl ]
    ++ lib.optionals (!webOnly) [ webkitgtk_4_1 ]
  );

  preBuild = lib.optionalString webOnly ''
    bun run build
  '';

  # ... rest of the phases guarded by lib.optionalString webOnly / !webOnly

  meta = {
    description = "Desktop workspace and headless server for Codex CLI and Claude Code";
    mainProgram = "codexia";
    platforms =
      if webOnly
      then lib.platforms.linux ++ lib.platforms.darwin
      else cargo-tauri.hook.meta.platforms;
    # ...
  };
})
```

Then `all-packages.nix` becomes a one-liner and `web-package.nix` is deleted entirely:

```nix
codexia-web = codexia.override { webOnly = true; };
```

## `versionCheckHook`

Please add `versionCheckHook` if possible.

## Smaller issues

**Consider adding an update script** which simplifies keeping the package up to date.

**`finalAttrs` is declared but never used** Use it for self-references (`finalAttrs.version`, `finalAttrs.pname`) or remove the parameter.

**`doCheck = false`** should have a brief comment explaining why, e.g. `# upstream has no tests`.

**Claude Code as a runtime dependency**: the description mentions Claude Code support but `postFixup` only wraps `codex` into PATH. Should `claude` also be wrapped, or is that intentional (users supply it separately)?
