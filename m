From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Tue, 17 Feb 2026 13:28:29 +0000
Message-ID: <491337.rc2817046162@nixpkgs.nixlore.dev>
In-Reply-To: <491337@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#discussion_r2817046162
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -74,5 +74,7 @@ buildGoModule rec {
>      ];
>      license = lib.licenses.agpl3Plus;
>      mainProgram = "minio";
> +    # package has been abandoned by upstream, to be removed for 26.05
> +    insecure = true;

```suggestion
    knownVulnerabilities = [
      "minio has been abandoned by upstream, to be removed for 26.05"
    ];
```

I think you would typically not set inseucre directly but add knownVulnerabilities. That way you also get some additional info to the user rather then having to look that up in the code.
