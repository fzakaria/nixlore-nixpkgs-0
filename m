From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] nixos/mautrix-whatsapp: adapt to new config file format (#420722)
Date: Mon, 06 Oct 2025 09:42:51 +0000
Message-ID: <446155.r3303616414@nixpkgs.nixlore.dev>
In-Reply-To: <446155@nixpkgs.nixlore.dev>
References: <446155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446155#pullrequestreview-3303616414
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks the manual build:
```
building '/nix/store/hjm3irsnc2q9yxq247xa27b7xhhl262l-nixos-manual-html.drv'
Traceback (most recent call last):
  File "/nix/store/jd3p8gpjda1x3pxh7li1dxhy0li5s3p3-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 38, in convert
    self._postprocess(infile, outfile, tokens)
  File "/nix/store/jd3p8gpjda1x3pxh7li1dxhy0li5s3p3-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/manual.py", line 686, in _postprocess
    self._redirects.validate(self._xref_targets)
  File "/nix/store/jd3p8gpjda1x3pxh7li1dxhy0li5s3p3-nixos-render-docs-0.0/lib/python3.12/site-packages/nixos_render_docs/redirects.py", line 167, in validate
    raise RedirectsError(
nixos_render_docs.redirects.RedirectsError: 
Keys of the redirects mapping must correspond to some identifier in the source.
    - module-services-mautrix-whatsapp
    - module-services-mautrix-whatsapp-migrate-configuration
    - module-services-mautrix-whatsapp-configuration

    This can happen when an identifier was removed or renamed.

    Added new content?
        redirects add-content ❬identifier❭ ❬path❭

    Moved existing content to a different output path?
        redirects move-content ❬identifier❭ ❬path❭

    Renamed existing identifiers?
        redirects rename-identifier ❬old-identifier❭ ❬new-identifier❭

    Removed content? (good for redirecting deprecations to new content or release notes)
        redirects remove-and-redirect ❬identifier❭ ❬target-identifier❭

    Note that you need to run `nix-shell doc` or `nix-shell nixos/doc/manual` to be able to run this command.

NOTE: If your Manual build passes locally and you see this message in CI, you probably need a rebase.
```

EDIT: Ok, I picked the wrong commit, sorry.
