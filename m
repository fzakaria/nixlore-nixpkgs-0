From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Thu, 05 Feb 2026 06:39:14 +0000
Message-ID: <481563.rc2767372909@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2762817936@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2762817936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2767372909
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -66,46 +95,62 @@ let
> [...]
> +            '';
> +            "plus" = ''
> +
> +              This is stock upstream Emacs, plus the patches from the
> +              homebrew-emacs-plus project.  It offers a wide range of extra
> +              functionality over regular Emacs package. Emacs+ intent is to give
> +              the most of ‘plus’ stuff by default, leaving only controversial
> +              options as opt-in.

> The docstring is copied verbatim from the introduction of the readme

I know that.

> I assume it refers to features inside emacs, not Nix.

It seems there is misunderstanding.

Not a darwin user, but I believe they provide a mechanism for users to easily include/enable some optional patches (referred to as "controversial options" in the doc string).

See https://github.com/d12frosted/homebrew-emacs-plus?tab=readme-ov-file#community-features

```yaml
# Apply community patches
# patches:
#   - patch-name-from-registry
```

This PR does not provide similar mechanism.  In addition, such mechanism is not very valuable since nix users already has `.overrideAttrs (old: { patches = old.patches or [ ] ++ [ ... ]; })`.  That's why I suggest not mentioning `opt-in` things.
