From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: unbreak on Darwin
Date: Sun, 12 Jul 2026 21:32:42 +0000
Message-ID: <541182.rc3567164967@nixpkgs.nixlore.dev>
In-Reply-To: <541182.patch.3acfab615efb@nixpkgs.nixlore.dev>
References: <541182@nixpkgs.nixlore.dev> <541182.patch.3acfab615efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541182#discussion_r3567164967
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
> @@ -22,6 +22,7 @@
>    libxrender,
>    python3,
>    withXorg ? true,
> +  withQuartz ? false,

Why not

```suggestion
  withQuartz ? stdenv.hostPlatform.isDarwin,
```
?
