From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix read past NUL
Date: Thu, 23 Jul 2026 15:05:22 +0000
Message-ID: <541663.rc3639172170@nixpkgs.nixlore.dev>
In-Reply-To: <541663.patch.d75cae80fa4a@nixpkgs.nixlore.dev>
References: <541663@nixpkgs.nixlore.dev> <541663.patch.d75cae80fa4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541663#discussion_r3639172170
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -367,9 +367,15 @@ void set_env_prefix(char *env, char *sep, char *prefix) {
> [...]
> +      if (*end_ptr == '\0') {
> +        assert_success(asprintf(&val, \"%s%s%.*s\", prefix, sep,
> +                                n_before - (int)sep_len, existing_env));
> +      } else {
> +        assert_success(asprintf(&val, \"%s%s%.*s%s\", prefix, sep,
> +                                n_before, existing_env,
> +                                existing_prefix + prefix_len + sep_len));
> +      }

Surely this is enough? In this branch we know the string is of the form `before sep prefix after` and we want to return `prefix sep before after`. The previous implementation incorrectly assumed that the string was of the form `before prefix sep after`, which is what you get for the suffix case instead.

```c
      int n_before = existing_prefix - existing_env - sep_len;
      assert_success(asprintf(&val, \"%s%s%.*s%s\", prefix, sep,
                              n_before, existing_env,
                              existing_prefix + prefix_len));
```
