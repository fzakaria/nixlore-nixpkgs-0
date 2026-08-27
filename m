From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-sitemap: init at 0.1.2
Date: Thu, 27 Aug 2026 08:36:51 +0000
Message-ID: <556802.rc3870074085@nixpkgs.nixlore.dev>
In-Reply-To: <556802.rc3868794252@nixpkgs.nixlore.dev>
References: <556802@nixpkgs.nixlore.dev> <556802.rc3868794252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556802#discussion_r3870074085
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-sitemap/package.nix b/pkgs/by-name/md/mdbook-sitemap/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  cargoHash = "sha256-7Rlrrnya8axhM4r9NxyONXkVL2lQde1BCfR3o+SIz/k=";
> +
> +  nativeCheckInputs = [ mdbook ];
> +  preCheck = ''
> +    cargo build --offline
> +  '';
> +

Because of this test

https://github.com/sonneko/mdbook-sitemap/blob/137e8470b986cac6b29f328cc0de8b297d210774/tests/mod.rs#L28-L43


When i tried to remove it, the tests fail because it doesn't find `mdbook-sitemap` in the `$PATH` and outputs this error

```txt
ERROR The command `mdbook-sitemap` wasn't found, is the `sitemap` backend installed? If you want to ignore this error when the `sitemap` backend is not installed, set `optional = true` in the `[output.sitemap]` section of the book.toml configuration file.
ERROR Rendering failed
        Caused by: Unable to run the backend `sitemap`
        Caused by: No such file or directory (os error 2)
```
