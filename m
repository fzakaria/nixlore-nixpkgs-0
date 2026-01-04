From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] probe-rs-tools: add udev rules
Date: Sun, 04 Jan 2026 01:17:08 +0000
Message-ID: <476735.rc2659248317@nixpkgs.nixlore.dev>
In-Reply-To: <476735.patch.6ae9c13dfc51@nixpkgs.nixlore.dev>
References: <476735@nixpkgs.nixlore.dev> <476735.patch.6ae9c13dfc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476735#discussion_r2659248317
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/probe-rs-tools/package.nix b/pkgs/by-name/pr/probe-rs-tools/package.nix
> @@ -8,6 +8,15 @@
> [...]
> +let
> +  # udev rules are in another unversioned repo
> +  webpage = fetchFromGitHub {
> +    owner = "probe-rs";
> +    repo = "webpage";
> +    rev = "054a0b16831593091a8a5624d0e2305573e860ee";
> +    hash = "sha256-2bUXqimnwbEhglLQvJBEvjQgmrZUi6pnFw/4J0GwGek=";
> +  };

I think it would make more sense to fetch the `udev` rule on its own since it's the only file needed from the repo:

```
udevRules = fetchurl {
    url = "https://raw.githubusercontent.com/probe-rs/webpage/054a0b16831593091a8a5624d0e2305573e860ee/public/files/69-probe-rs.rules";
    hash = "sha256-yjxld5ebm2jpfyzkw+vngBfHu5Nfh2ioLUKQQDY4KYo=";
};
```
