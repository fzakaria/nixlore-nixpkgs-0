From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eilmeldung: init at 1.7.2
Date: Sun, 09 Aug 2026 14:26:46 +0000
Message-ID: <550571.rc3744114899@nixpkgs.nixlore.dev>
In-Reply-To: <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
References: <550571@nixpkgs.nixlore.dev> <550571.patch.d241d4632b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550571#discussion_r3744114899
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  BINDGEN_EXTRA_CLANG_ARGS = lib.concatStringsSep " " [
> +    "-I${glib.dev}/include/glib-2.0"
> +    "-I${glib.out}/lib/glib-2.0/include/"
> +  ];
> +
> +  meta = {

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  meta = {
```
Some basic tests are nice, this one just checks the package version against `package --version` (I haven't checked your package does have this flag, if it's another one, it should be set. Search the nixpkgs manual for reference).

Just don't forget to add versionCheckHook as an input
