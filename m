From: "sxhsxy" <sxhsxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: put bubblewrap on the wrapper PATH
Date: Wed, 11 Nov 2026 07:54:27 +0000
Message-ID: <585319.c6790376528@nixpkgs.nixlore.dev>
In-Reply-To: <585319@nixpkgs.nixlore.dev>
References: <585319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585319#issuecomment-6790376528
X-GitHub-Login: sxhsxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that's a good catch — I've gated it and adopted the shape from your draft.

The wrapper now derives its `PATH` from a single binding:

```nix
let
  runtimePath = lib.makeBinPath (
    [ pnpm_11 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
  );
in
stdenv.mkDerivation (finalAttrs: {
```

and passes `--prefix PATH : ${runtimePath}`. On Linux this is byte-identical to what the
PR did before, so the runtime behaviour I reported is unchanged; on other platforms the
`PATH` stays exactly as it was.
