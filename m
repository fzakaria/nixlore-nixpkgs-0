From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joypixels: Fix license
Date: Mon, 28 Sep 2026 17:33:46 +0000
Message-ID: <567953.rc4125191340@nixpkgs.nixlore.dev>
In-Reply-To: <567953.patch.26486f5e3200@nixpkgs.nixlore.dev>
References: <567953@nixpkgs.nixlore.dev> <567953.patch.26486f5e3200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567953#discussion_r4125191340
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joypixels/package.nix b/pkgs/by-name/jo/joypixels/package.nix
> @@ -23,18 +23,19 @@ let
> [...]
> -    fullName = "JoyPixels ${capitalized} License Appendix";
> -    url = "https://cdn.joypixels.com/distributions/${systemTag}/appendix/joypixels-license-appendix.pdf";
> +  joypixels-license-appendix = lib.licenses.mkLicense {
> +    shortName = "JoyPixels-NixOS-Appendix";
> +    fullName = "JoyPixels ${systemSpecific.capitalized} License Appendix";
> +    url = "https://cdn.joypixels.com/distributions/${systemSpecific.systemTag}/appendix/joypixels-license-appendix.pdf";
>      free = false;
> +    redistributable = true;

The exception does not appear to propagate redistributability:

```
nix-repl> lib.licenses.isRedistributable joypixels.meta.license
false
```
