From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kftray: init at 0.27.30
Date: Sat, 08 Aug 2026 23:29:03 +0000
Message-ID: <450805.rc3741936709@nixpkgs.nixlore.dev>
In-Reply-To: <450805.rc3616114988@nixpkgs.nixlore.dev>
References: <450805@nixpkgs.nixlore.dev> <450805.rc3616114988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450805#discussion_r3741936709
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +    nativeCheckInputs = [
> +      cargo-nextest
> +    ];
> +
> +    # The below is equivalent to running the mise test:back task. The mise
> +    # test:server task is skipped since it requires docker.
> +    checkPhase = ''

I have now fixed it by:

1. Setting INSTA_UPDATE=always so that the snapshot tests (the majority of the failing tests above) succeeds. The snapshots aren't saved in the VCS so this must be done. This is also set in the Github worklow CI in the kftray repository.
2. Skip a test that executes a http request to Github.
3. Skip a test that requires an editor (`vim`/`nano`/.. in linux, `open` in mac) in $PATH. Could probably extend the PATH prior to the test in order to fix this, but I don't think it's worth it.
