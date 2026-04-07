From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 07 Apr 2026 09:02:03 +0000
Message-ID: <506150.rc3043939213@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3043939213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  deriv = stdenvNoCC.mkDerivation {
> +    inherit pname version;
> +
> +    src = fetchurl {
> +      url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${version}/${platformInfo.platform}/mpm";
> +      inherit (platformInfo) hash;
> +    };

```suggestion

let
  deriv = stdenvNoCC.mkDerivation (finalAttrs: {
    pname = "mpm";
    version = "2026.3";

    src = fetchurl (
      let
        platformInfo =
          {
            aarch64-darwin = {
              platform = "maca64";
              hash = "sha256-ESqG7cmVvWfilKN/pM/f6bxPv5Vs8wJ5p2Ne8DD4dI8=";
            };
            x86_64-linux = {
              platform = "glnxa64";
              hash = "sha256-lsCa2xT0mXUGunNcs2PsE04ItOOybxlQhmNuKa/qs6M=";
            };
          }
          .${stdenvNoCC.hostPlatform.system};
      in
      {
        url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${finalPackage.version}/${platformInfo.platform}/mpm";
        inherit (platformInfo) hash;
      }
    );
```

Use `finalAttrs` pattern and some cleanup
