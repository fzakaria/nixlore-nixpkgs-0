From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberaforms: init at 4.8.1
Date: Fri, 27 Mar 2026 11:24:16 +0000
Message-ID: <502754.rc3000444711@nixpkgs.nixlore.dev>
In-Reply-To: <502754.rc3000054708@nixpkgs.nixlore.dev>
References: <502754@nixpkgs.nixlore.dev> <502754.rc3000054708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502754#discussion_r3000444711
X-GitHub-Login: phanirithvij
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

removed manual pytest command, and running all tests.
