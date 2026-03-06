From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdev: init at 3.8.1
Date: Fri, 06 Mar 2026 05:53:30 +0000
Message-ID: <491088.rc2893984394@nixpkgs.nixlore.dev>
In-Reply-To: <491088.rc2893223098@nixpkgs.nixlore.dev>
References: <491088@nixpkgs.nixlore.dev> <491088.rc2893223098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491088#discussion_r2893984394
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdev/update.nix b/pkgs/by-name/we/webdev/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +  dart,
> +  nix,
> +}:
> +let
> +  name = "update-webdev";
> +  packageName = "webdev";
> +  packageDir = toString ./.;
> +in

All hardcoded variables I pulled out into let-in for clarity. One could argue that `toString ./. ` is not hardcoded but it's not descriptive enough so I also pulled it out there to make the reader know that that's a _package directory_
If you can notice, for the most part you can take this string and put it into any dart package, change the first two variables of the let-in and it would work on any dart package because the bash script itself doesn't assume much.
