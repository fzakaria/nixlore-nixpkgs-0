From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: Remove __allowFileset option
Date: Sat, 04 Jul 2026 09:21:43 +0000
Message-ID: <538311.rc3522919449@nixpkgs.nixlore.dev>
In-Reply-To: <538311.patch.3ab67da54c3b@nixpkgs.nixlore.dev>
References: <538311@nixpkgs.nixlore.dev> <538311.patch.3ab67da54c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538311#discussion_r3522919449
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -68,31 +64,16 @@ in
>    ...
>  }@args:
>  
> +assert lib.assertMsg (
> +  !args ? __allowFileset
> +) "__allowFileset option was removed as it's no longer neeed, please remove it.";


Personally, I think this is simpler[^1] without using`lib`:

```suggestion
assert args ? __allowFileset -> throw "__allowFileset option was removed as it's no longer neeed, please remove it.";
```

[^1]: No negation, no function call, no abstractions
