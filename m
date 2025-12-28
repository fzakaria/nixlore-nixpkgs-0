From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: v1.1.0 -> v1.2.0
Date: Sun, 28 Dec 2025 16:27:25 +0000
Message-ID: <474401.rc2649797220@nixpkgs.nixlore.dev>
In-Reply-To: <474401.patch.fb180a50b387@nixpkgs.nixlore.dev>
References: <474401@nixpkgs.nixlore.dev> <474401.patch.fb180a50b387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474401#discussion_r2649797220
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -2,26 +2,77 @@
> [...]
> +    else if enableDarwin then
> +      "${pname}-darwin"
> +    else
> +      pname;
> +in
> +
> +lib.trivial.throwIfNot (lib.all (x: x.assertion) assertions)
> +  (lib.concatMapStringsSep "\n" (x: x.message) (lib.filter (x: !x.assertion) assertions))

You can use `assert` with `lib.assertMsg` to avoid this:

```
assert lib.assertMsg (stdenv.hostPlatform.isLinux -> (lib.xor enableX11 enableWayland)) "Exactly one of enableWayland, enableX11 must be true";
```
