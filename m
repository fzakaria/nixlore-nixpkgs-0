From: "jdeitmerg" <jdeitmerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: fails to build latest release
Date: Mon, 09 Nov 2026 19:18:43 +0000
Message-ID: <565909.c6749134447@nixpkgs.nixlore.dev>
In-Reply-To: <565909@nixpkgs.nixlore.dev>
References: <565909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565909#issuecomment-6749134447
X-GitHub-Login: jdeitmerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone coming here with the same problem: Let me save you some tokens.

`configuration.nix`:

```conf
  # Work around the outdated ripgrep path in the 26.05 VS Code packaging.
  # vscode-fhs wraps this package, so apply the fix before creating the wrapper.
  nixpkgs.overlays = [
    (final: prev: {
      vscode = prev.vscode.overrideAttrs (oldAttrs:
        let
          originalPostPatch = oldAttrs.postPatch or "";
          patchedPostPatch = builtins.replaceStrings
            [ "@vscode/ripgrep/bin/rg" ]
            [ "@vscode/ripgrep-universal/bin/linux-x64/rg" ]
            originalPostPatch;
        in
        if patchedPostPatch == originalPostPatch then
          prev.lib.warn
            "VS Code ripgrep workaround no longer applies: the old path is gone. Remove the workaround overlay from configuration.nix and rebuild to verify."
            { }
        else {
          postPatch = patchedPostPatch;
        });
    })
  ];

```

Works for me, at least for the `vscode-fhs` package. 🤷‍♂️
