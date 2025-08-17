From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsdiff: init at 1.85
Date: Sun, 17 Aug 2025 22:23:55 +0000
Message-ID: <427461.rc2281041767@nixpkgs.nixlore.dev>
In-Reply-To: <427461.patch.31695681ed64@nixpkgs.nixlore.dev>
References: <427461@nixpkgs.nixlore.dev> <427461.patch.31695681ed64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427461#discussion_r2281041767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -26704,6 +26704,43 @@ with self;
> [...]
> +
> +    preFixup = ''
> +      # nsdiff requires dig and named-compilezone
> +      wrapProgram $out/bin/nsdiff --prefix PATH : ${
> +        with pkgs;
> +        lib.makeBinPath [
> +          dig
> +          dig.out

```suggestion
          dnsutils
```
this just works by accident
