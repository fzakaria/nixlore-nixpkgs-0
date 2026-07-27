From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix test expectations for the reload options
Date: Mon, 27 Jul 2026 11:46:52 +0000
Message-ID: <545732.rc3656767586@nixpkgs.nixlore.dev>
In-Reply-To: <545732.patch.35963724cf7b@nixpkgs.nixlore.dev>
References: <545732@nixpkgs.nixlore.dev> <545732.patch.35963724cf7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545732#discussion_r3656767586
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/test.nix b/lib/services/test.nix
> @@ -91,10 +91,16 @@ let
>      ];
>    };
>  
> +  # Every service carries some assertions that hold; only the violated ones are of interest here.
> +  failures = lib.filter (a: !a.assertion);
> +

```suggestion

# The goal of this test is to perform and check a complete evaluation of all options.
# Only filter out values that are truly infeasible to check, such as function values.
```
