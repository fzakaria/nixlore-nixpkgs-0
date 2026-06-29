From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Mon, 29 Jun 2026 20:59:29 +0000
Message-ID: <536666.rc3494674042@nixpkgs.nixlore.dev>
In-Reply-To: <536666.r4595314675@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.r4595314675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3494674042
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hare-tools/hare-update/default.nix b/pkgs/development/tools/hare-tools/hare-update/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      hare-update is a Hare add-on which assists in migrating a Hare codebases
> +      to a newer release of Hare by scanning your code, identifying areas
> +      impacted by breaking changes, and suggesting the appropriate fix.
> +    '';
> +    homepage = "https://git.sr.ht/~sircmpwn/hare-update";
> +    license = lib.licenses.eupl12;
> +    maintainers = with lib.maintainers; [ snifexx ];
> +    inherit (hareToolsHook.meta) platforms badPlatforms;

Same thing: this is pointless, and this is actually worse that `hareToolsHook` because it is also not true.

Please add the platforms in which `hare-tools` supports as a host. As written write now this confuses host and target of the Hare compiler, which it is not necessarily true that they are equal in all cases.
