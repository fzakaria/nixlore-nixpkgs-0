From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.mypyllant: 0.9.11 -> 0.9.12
Date: Sat, 28 Feb 2026 09:06:24 +0000
Message-ID: <495118.rc2867267969@nixpkgs.nixlore.dev>
In-Reply-To: <495118.rc2867262283@nixpkgs.nixlore.dev>
References: <495118@nixpkgs.nixlore.dev> <495118.rc2867262283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495118#discussion_r2867267969
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
> @@ -19,15 +19,17 @@
> [...]
>      owner = "signalkraft";
>      repo = "mypyllant-component";
>      tag = "v${version}";
> -    hash = "sha256-wkUz5pPO50yfWbZBa+Z+9WKIZKCJhJVn8/HlzZwSZVY=";
> +    hash = "sha256-vXzcVua2cGQXXeug6Zy4AAeTok+BLH5k+krq3UBuQjw=";
>    };
>  
> +  ignoreVersionRequirement = [ "myPyllant" ];

I believe there's a tradeoff between being able to automatically update these two packages and the chance that a bug sneaks in.

Since the myPyllant component has quite extensive tests, there's a good chance that any bugs will be caught during the build (in this particular case, the errors were indeed found in the tests, so that's great). If a test fails, then the automatic update would fail and we'll have to manually resolve the problems. But if the tests pass, we have a high likelihood that the component will work. Moreover, soon after, the component would be updated too, so any breakage would resolve itself eventually.

Given this, I believe it will be a good tradeoff, but I'm definitely okay with either way. What do you think?
