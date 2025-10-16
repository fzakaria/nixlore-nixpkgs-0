From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 16 Oct 2025 15:18:14 +0000
Message-ID: <452275.rc2436438426@nixpkgs.nixlore.dev>
In-Reply-To: <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2436438426
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/generate_grammars.py b/pkgs/by-name/he/helix/generate_grammars.py
> @@ -0,0 +1,154 @@
> [...]
> +        default=Path("grammars.json"),
> +        help="Output JSON file (default: grammars.json)",
> +    )
> +    parser.add_argument(
> +        "-j",
> +        "--jobs",
> +        type=int,
> +        default=16,

I'd recommend doing CPU count by default
```suggestion
        default=os.cpu_count(),
```
