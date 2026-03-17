From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterleaks: init at 1.1.1
Date: Tue, 17 Mar 2026 23:48:41 +0000
Message-ID: <500863.rc2950112139@nixpkgs.nixlore.dev>
In-Reply-To: <500863.patch.101bc3041979@nixpkgs.nixlore.dev>
References: <500863@nixpkgs.nixlore.dev> <500863.patch.101bc3041979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500863#discussion_r2950112139
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "betterleaks";
> +    repo = "betterleaks";
> +    tag = "v${version}";
> +    hash = "sha256-PJGFvm+QoExUMliL6rvBAKKjt8Ce5VZfQxCYbpXUXfU=";
> +  };

```suggestion
buildGoModule (finalAttrs: {
  pname = "betterleaks";
  version = "1.1.1";

  src = fetchFromGitHub {
    owner = "betterleaks";
    repo = "betterleaks";
    tag = "v${finalAttrs.version}";
    hash = "sha256-PJGFvm+QoExUMliL6rvBAKKjt8Ce5VZfQxCYbpXUXfU=";
  };
```
