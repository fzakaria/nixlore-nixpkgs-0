From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberaforms: init at 4.8.1
Date: Fri, 27 Mar 2026 09:58:58 +0000
Message-ID: <502754.rc3000054708@nixpkgs.nixlore.dev>
In-Reply-To: <502754.patch.62aeff1b860f@nixpkgs.nixlore.dev>
References: <502754@nixpkgs.nixlore.dev> <502754.patch.62aeff1b860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502754#discussion_r3000054708
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liberaforms/package.nix b/pkgs/by-name/li/liberaforms/package.nix
> @@ -0,0 +1,269 @@
> [...]
> +    runHook preCheck
> +
> +    # Run pytest on the installed version. A running postgres database server is needed.
> +    pushd tests
> +    cp test.ini.example test.ini
> +    pytest -k "not test_save_smtp_config\
> +      and not test/ext/test_horizontal_shard.py\
> +      and not TestE2EEDisabledFeatures"

Why are these tests disabled? they seem to be passing:

```
================= 312 passed, 2 skipped, 22 warnings in 41.83s =================
```
