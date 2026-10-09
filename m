From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Fri, 09 Oct 2026 07:29:35 +0000
Message-ID: <571418.rc4227739703@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4227739703
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +      OR [
> +        mit
> +        asl20
> +        ofl
> +        isc
> +        cc-by-30
> +        cc0
> +      ];

Should be:

```nix
AND [
  (OR [ mit asl20 ])
  ofl
  isc
  cc-by-30
  cc0
]
```

The SCOWL license should technically be listed, but its permissive and nixpkgs (incorrectly) marks it as MIT. I'd just put a comment like `# scowl`.
