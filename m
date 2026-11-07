From: "brko7" <brko7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pre-commit: builds the source .NET SDK on aarch64-darwin (about 30 min)
Date: Sat, 07 Nov 2026 11:30:28 +0000
Message-ID: <584390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584390
X-GitHub-Login: brko7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pre-commit` on `aarch64-darwin` compiles the whole source-built .NET SDK, which takes about 30 minutes on an M-series Mac, even though the package's tests and dotnet hooks are not used by most users.

### Repro

On nixpkgs `4fe25e12eb9f4c744966dd3de5a05246cf098601` (2026-11-06):

```
nix build --dry-run --system aarch64-darwin \
  "github:NixOS/nixpkgs/4fe25e12eb9f4c744966dd3de5a05246cf098601#pre-commit"
```

The dry run lists seven derivations to build, including `dotnet-stage0-vmr-8.0.33`, `dotnet-vmr-8.0.33`, `dotnet-sdk-8.0.133` and `dotnet-sdk-wrapped-8.0.133`.

### Cause

`pkgs/by-name/pr/pre-commit/package.nix`:

```nix
dotnet-sdk = dotnetCorePackages.sdk_8_0-source;
dotnetAvailable = lib.meta.availableOn stdenv.buildPlatform dotnet-sdk;
...
++ lib.optional dotnetAvailable dotnet-sdk;   # nativeCheckInputs
```

On Darwin, `dotnetAvailable` is true, so the source-built SDK is pulled in. `doCheck = false` does not remove it, because the input is in `nativeCheckInputs` and the derivation still depends on it. The `test_dotnet_` tests are already skipped via `!dotnetAvailable`, so the cost is paid for nothing.

### Workaround

Marking the SDK unavailable removes it from the closure, and the version stays the same:

```nix
pre-commit = prev.pre-commit.override {
  dotnetCorePackages = { sdk_8_0-source = { meta.platforms = [ ]; }; };
};
```

### Related

- #450554 (closed as a duplicate of #462451, "Build failure: swift 5.10"). The dependency chain there is `pre-commit → dotnet-sdk → swift`.

### Question for maintainers

Should `pre-commit` skip the dotnet dependency on Darwin by default (for example, by also requiring `!stdenv.hostPlatform.isDarwin`, or by using a binary SDK there), leaving dotnet hooks to users who opt in? I can send a PR if that is the preferred direction.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584390
