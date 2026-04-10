From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: don't perform Bash expansion
Date: Fri, 10 Apr 2026 18:23:15 +0000
Message-ID: <508672.rc3066048026@nixpkgs.nixlore.dev>
In-Reply-To: <508672.patch.b3981c089675@nixpkgs.nixlore.dev>
References: <508672@nixpkgs.nixlore.dev> <508672.patch.b3981c089675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508672#discussion_r3066048026
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -923,19 +923,14 @@ rec {
>          name_ = if name == null then baseNameOf (toString url) else name;
>        in
>        {
> +        inherit msg;
> +        passAsFile = [ "msg" ];

I've been actively working removing `passAsFile` from nixpkgs because it doesn't work with `structuredAttrsByDefault = true;`, which is [something that is being worked towards](https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-3651221292).

Would you consider an implementation that uses `__structuredAttrs = true;` instead?
Possibly `printf "%s" "$msg"` just works in that case.

I have no strong opinion about the goal of this PR, just potential the implementation :)
