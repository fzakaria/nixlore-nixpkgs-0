From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 09:22:47 +0000
Message-ID: <481927.rc2711677194@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2711677194
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +  /*
> +    fix two breaking tests by providing full out path
> +    AssertionError: Calls not found
> +    AssertionError: 'add_file_to_minio' does not contain all of ...
> +  */
> +  preCheck = ''
> +    # dev.py is required for tests, restore it
> +    mv dev.py.bak $out/${python.sitePackages}/pdfding/core/settings/dev.py

`out/${python.sitePackages}/pdfding` repeats a lot in the derivation, how about we store and use it from an env var? something like (name subject to change):

```nix
  env.PDFDING_OUT_DIR = "${placeholder "out"}/${python.sitePackages}/pdfding";
```
