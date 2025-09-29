From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy: init at 1.62.0
Date: Mon, 29 Sep 2025 16:32:33 +0000
Message-ID: <447158.rc2388576012@nixpkgs.nixlore.dev>
In-Reply-To: <447158.patch.148b4a29474b@nixpkgs.nixlore.dev>
References: <447158@nixpkgs.nixlore.dev> <447158.patch.148b4a29474b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447158#discussion_r2388576012
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      echo "Could not find smithy binary at bin/smithy"
> +      exit 1
> +    fi
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Because of how the Nix interpreter works, using `with lib;` in Nixpkgs has a measureable slowdown due to having to crawl `with` stacks. So Nixpkgs is trying to move away from that. 
```suggestion
  meta = {
```
