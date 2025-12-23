From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.qtile{,-extras}: 0.34.0 -> 0.34.1
Date: Tue, 23 Dec 2025 12:51:47 +0000
Message-ID: <470821.rc2643097060@nixpkgs.nixlore.dev>
In-Reply-To: <470821.patch.974b5bb22b9e@nixpkgs.nixlore.dev>
References: <470821@nixpkgs.nixlore.dev> <470821.patch.974b5bb22b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470821#discussion_r2643097060
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -23,16 +23,18 @@
> [...]
>      owner = "elParaguayo";
>      repo = "qtile-extras";
>      tag = "v${version}";
> -    hash = "sha256-hDbNp9izcv8oaLkBbyjsY7vWZpC3vbuMlXi14cMOC3M=";
> +    hash = "sha256-CtmTZmUQlqkDPd++n3fPbRB4z1NA4ZxnmIR84IjsURw=";
>    };
>  
> +  patches = [ ./fix-eval-value-unpack.patch ];

Could you explain this test in a comment? What is it doing (the name of the patch is not enough). Also, for that it'd be more comfortable to use:

```suggestion
  patches = [
    # Explanation...
    ./fix-eval-value.unpack.patch
  ];
```

And most importantly: Is this patch included upstream? If so, maybe use `fetchpatch`, and if not, please explain why not sent it upstream.
