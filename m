From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krename: re-init at 5.0.60
Date: Sun, 07 Sep 2025 16:29:42 +0000
Message-ID: <440935.rc2328755768@nixpkgs.nixlore.dev>
In-Reply-To: <440935.patch.6fb4f94696df@nixpkgs.nixlore.dev>
References: <440935@nixpkgs.nixlore.dev> <440935.patch.6fb4f94696df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440935#discussion_r2328755768
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    rev = "5ad5f5a1f0a1c7573fa1b872a1472dec96fe0dd7";
> +    hash = "sha256-fGNiIGGq10F71wh37aKDB7Q3fCxSXqttg/176LH3nVM=";
> +  };
> +
> +  buildInputs = with kdePackages; [
> +    exiv2
> +    podofo

Krename doesn't detect podofo in 1.0 but only in 0.10 (tested)
```suggestion
  podofo_0_10,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "krename";
  version = "5.0.60-unstable-2025-09-02";

  # For when the next stable release is made
  # src = fetchurl {
  #   url = "mirror://kde/stable/krename/${version}/src/krename-${finalAttrs.version}.tar.xz";
  #   hash = "sha256-sjxgp93Z9ttN1/VaxV/MqKVY+miq+PpcuJ4er2kvI+0=";
  # };

  src = fetchFromGitLab {
    domain = "invent.kde.org";
    owner = "utilities";
    repo = "krename";

    rev = "5ad5f5a1f0a1c7573fa1b872a1472dec96fe0dd7";
    hash = "sha256-fGNiIGGq10F71wh37aKDB7Q3fCxSXqttg/176LH3nVM=";
  };

  buildInputs = with kdePackages; [
    exiv2
    podofo_0_10
```
