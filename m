From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Tue, 13 Jan 2026 06:47:20 +0000
Message-ID: <474068.rc2685066742@nixpkgs.nixlore.dev>
In-Reply-To: <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2685066742
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "-X main.appVersion=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.rev}"
> +    "-X main.buildDate=1970-01-01T00:00:00Z"
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = argonaut;

Expanding on [my above comment](https://github.com/NixOS/nixpkgs/pull/474068/changes#r2685062439), this line would be changed to

```suggestion
      package = finalAttrs.finalPackage;
```
