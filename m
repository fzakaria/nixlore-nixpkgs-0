From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crush: init at 0.2.1
Date: Sun, 03 Aug 2025 11:40:43 +0000
Message-ID: <430571.rc2249939196@nixpkgs.nixlore.dev>
In-Reply-To: <430571.rc2249825813@nixpkgs.nixlore.dev>
References: <430571@nixpkgs.nixlore.dev> <430571.rc2249825813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430571#discussion_r2249939196
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/charmbracelet/crush/internal/version.Version=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = false;

Alright, I've skipped the tests that fail and had to postPatch rename the TestMain func in the openai_test.go, as it always caused a panic in the sandbox. Open to other suggestions but it builds on x86_64-linux and aarch64-darwin for me now.
