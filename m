From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30: add a patch to fix upstream bug 80851
Date: Thu, 23 Apr 2026 14:22:47 +0000
Message-ID: <512745.rc3131520486@nixpkgs.nixlore.dev>
In-Reply-To: <512745.patch.36249da6df6b@nixpkgs.nixlore.dev>
References: <512745@nixpkgs.nixlore.dev> <512745.patch.36249da6df6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512745#discussion_r3131520486
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -111,6 +111,10 @@ in
>      rev = "emacs-30.2";
>      hash = "sha256-W2eZ+cNQhi/fMeRkwOqSKU7Vzvp43WUOpiwaLLNEXtg=";
>      patches = fetchpatch: [
> +      (builtins.path {
> +        name = "fix-off-by-one-mistake-80851.patch";
> +        path = ./fix-off-by-one-mistake-80851-30.patch;
> +      })

```suggestion
      (fetchpatch {
        name = "fix-off-by-one-mistake-80851-CVE-2026-6861.patch";
        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=8f535370b9efbc91673b20c6987a5cae4f6dc562";
        hash = "sha256-ny44eIi8DUa9pQhVGzhGz4H6FXU4+ki86SITLXhkwpw=";
      })
```

Fetching patches from upstream repo (or other distribution) is preferred.  In addition, it would be good to also mention the CVE number in `name`.
