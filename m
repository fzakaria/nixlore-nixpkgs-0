From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Thu, 30 Oct 2025 11:09:02 +0000
Message-ID: <456583.rc2477586990@nixpkgs.nixlore.dev>
In-Reply-To: <456583.rc2476870787@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.rc2476870787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2477586990
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "shimejictl";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "CluelessCatBurger";
> +    repo = "wl_shimeji";
> +    rev = "bf0150a313c3df271d249d3e14a17b48193f67e8";
> +    hash = "sha256-KuqKzIU8AYz/0/1++b8EuefLOoHF5oQELG1py7cI+rw=";

> PREFIX better belongs to makeFlags or, if it's only for installing, installFlags (I've tested that i works as intended)

True, thank you. It is only for installing so `installFlags` should be preferred
```nix
  installFlags = [
    "PREFIX=$(out)"
  ];
```
