From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsstrike: init at 3.1.6
Date: Sun, 04 Jan 2026 23:34:58 +0000
Message-ID: <459084.rc2660008792@nixpkgs.nixlore.dev>
In-Reply-To: <459084.patch.4e133797ae4d@nixpkgs.nixlore.dev>
References: <459084@nixpkgs.nixlore.dev> <459084.patch.4e133797ae4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459084#discussion_r2660008792
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xsstrike/package.nix b/pkgs/by-name/xs/xsstrike/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Most advanced XSS scanner";
> +    homepage = "https://github.com/s0md3v/XSStrike";
> +    license = lib.licenses.gpl3;

As there is no upstream statement about "...any later version". From my point of view we should make it as `gpl3Only`.

```suggestion
    license = with lib.licenses; [
      gpl3Only
      
      # sqlmap WAF rules
      gpl2Plus
      
      # retirejslib
      asl20
    ];
```
