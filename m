From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Sat, 01 Aug 2026 12:52:11 +0000
Message-ID: <547493.rc3695641045@nixpkgs.nixlore.dev>
In-Reply-To: <547493.patch.abf51656f8eb@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.patch.abf51656f8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3695641045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    __structuredAttrs = true;
> +
> +    buildInputs = [ openssl ];
> +    # A requirement to execute the tests, as this tool uses it as a dependency by default
> +    nativeCheckInputs = [ jujutsu ];
> +    nativeBuildInputs = [
> +      makeBinaryWrapper

```suggestion
      makeBinaryWrapper
      pkg-config
```

```
  Could not find openssl via pkg-config:
  Could not run `PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags openssl`
  The pkg-config command could not be found.
```
