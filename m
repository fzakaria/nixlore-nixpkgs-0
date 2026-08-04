From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: fix read past NUL
Date: Tue, 04 Aug 2026 23:56:17 +0000
Message-ID: <541663.rc3716980780@nixpkgs.nixlore.dev>
In-Reply-To: <541663.rc3639172170@nixpkgs.nixlore.dev>
References: <541663@nixpkgs.nixlore.dev> <541663.rc3639172170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541663#discussion_r3716980780
X-GitHub-Login: accelbread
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

Yup, that also works. Updated the PR.
