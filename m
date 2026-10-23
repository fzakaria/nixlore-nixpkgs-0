From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Fri, 23 Oct 2026 18:00:26 +0000
Message-ID: <572291.rc4362702565@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4362702565
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dejagnu/package.nix b/pkgs/by-name/de/dejagnu/package.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>    configureScript = "../configure";
>  
> -  doCheck = !(with stdenv.hostPlatform; isDarwin && isAarch64);
> +  doCheck = !stdenv.hostPlatform.isDarwin;

```suggestion
  doCheck = true;
```

Check phase appears to work on Darwin.
