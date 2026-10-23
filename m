From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tauon: fails to launch on x86_64-linux "Namespace Pango not available"
Date: Fri, 23 Oct 2026 01:09:50 +0000
Message-ID: <577587.c6354945137@nixpkgs.nixlore.dev>
In-Reply-To: <577587@nixpkgs.nixlore.dev>
References: <577587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577587#issuecomment-6354945137
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a result of a recent staging merge that broke the package definition. The fix is included in #575801, but if you want to apply it early you can use an equivalent-ish overrideAttrs and it should work fine:

```nix
(pkgs.tauon.overrideAttrs (oldAttrs: {
  makeWrapperArgs = oldAttrs.makeWrapperArgs ++ [ "--prefix" "PYTHONPATH" ":" "${placeholder "out"}/share/tauon" ];

  preFixup = ''
    makeWrapperArgs+=(--set GI_TYPELIB_PATH "$GI_TYPELIB_PATH")
  '';
}))
```

I haven't tested the above exactly, only the fix I linked, but it _should_ work.
