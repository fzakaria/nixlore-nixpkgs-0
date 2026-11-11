From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uabea: init at 8
Date: Wed, 11 Nov 2026 11:14:43 +0000
Message-ID: <583463.rc4537188162@nixpkgs.nixlore.dev>
In-Reply-To: <583463.patch.4775e7abe89c@nixpkgs.nixlore.dev>
References: <583463@nixpkgs.nixlore.dev> <583463.patch.4775e7abe89c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583463#discussion_r4537188162
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ua/uabea/package.nix b/pkgs/by-name/ua/uabea/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  patches = [ ./config-directory.patch ];
> +
> +  postPatch = ''
> +    # .NET 6 is unsupported; build and run using .NET 8 instead.
> +    substituteInPlace */*.csproj --replace-fail net6.0 net8.0

.NET 8 reached end of support on November 10, 2026, and will no longer receive security updates.

Would it make sense to target .NET 10 LTS instead?
