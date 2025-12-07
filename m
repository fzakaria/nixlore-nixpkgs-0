From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] startup-disk: init at 0.1.5
Date: Sun, 07 Dec 2025 11:46:11 +0000
Message-ID: <468068.rc2596254338@nixpkgs.nixlore.dev>
In-Reply-To: <468068.rc2596190029@nixpkgs.nixlore.dev>
References: <468068@nixpkgs.nixlore.dev> <468068.rc2596190029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468068#discussion_r2596254338
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/startup-disk/package.nix b/pkgs/by-name/st/startup-disk/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    tag = "${version}";
> +    hash = "sha256-258whEX6hKqfrk2aII15tuFEuB7NQUCNLEmi3OCOWV4=";
> +    domain = "gitlab.gnome.org";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    glib.dev

Oh I had missed that. Yes it does make sense. See existing usages in https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22glib%20%23%20glib-compile-resources%22&type=code

You can write it with a comment to show why it's also in nativeBuildInputs

```
glib # glib-compile-resources
```
