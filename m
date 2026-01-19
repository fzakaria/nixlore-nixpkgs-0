From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Mon, 19 Jan 2026 12:05:24 +0000
Message-ID: <479404.rc2704491626@nixpkgs.nixlore.dev>
In-Reply-To: <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.patch.95f3d6da26f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2704491626
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    description = "Open source library and filter for adding Authenticated Received Chain (ARC) support (RFC 8617) to email messages";
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    license = with lib.licenses; [
> +      bsd2
> +      sendmail
> +    ];
> +    platforms = lib.platforms.unix;
> +    maintainers = [ lib.maintainers.lucasbergman ];

Not a blocker, but using `with lib.maintainers` _seems_ to be generally preferred based on recently merged PRs:


```suggestion
    maintainers = with lib.maintainers; [ lucasbergman ];
```
