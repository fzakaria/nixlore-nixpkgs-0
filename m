From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: server error after sending prompt
Date: Fri, 18 Sep 2026 09:38:52 +0000
Message-ID: <563241.c5728169843@nixpkgs.nixlore.dev>
In-Reply-To: <563241@nixpkgs.nixlore.dev>
References: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241#issuecomment-5728169843
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GPT-5.6-Sol led me to test disabling minification and/or splitting. Disabling the latter seems to fix it.
> [...]
> I did first try regenerating the node_modules hash. It doesn't seem to be necessary, but I thought it a sign that it did change.

This works for me as I wait for an upstream solution!

```nix
{
  environment.systemPackages = let
      opencode = pkgs.opencode.overrideAttrs (
        final: prev: {
          postPatch = prev.postPatch + ''
            # fix for bun 1.4.x
            substituteInPlace packages/opencode/script/build.ts \
              --replace-fail 'splitting: true,' 'splitting: false,'
          '';
        }
      );
    in
      [ opencode ];
}
```
