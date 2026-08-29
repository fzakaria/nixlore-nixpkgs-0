From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 20:38:10 +0000
Message-ID: <557780.rc3887623651@nixpkgs.nixlore.dev>
In-Reply-To: <557780.patch.79dc4ce5d359@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev> <557780.patch.79dc4ce5d359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#discussion_r3887623651
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digilent-waveforms/package.nix b/pkgs/by-name/di/digilent-waveforms/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  };
> +
> +  package = stdenv.mkDerivation {
> +    pname = "digilent-waveforms";
> +    version = "3.25.1";
> +
> +    src =
> +      srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

And there finalAttrs
```suggestion
let
  version = "3.25.1";
  srcs = {
    x86_64-linux = fetchurl {
      url = "https://files.digilent.com/Software/Waveforms/${version}/digilent.waveforms_${version}_amd64.deb";
      hash = "sha256-0peaq3JskgKkihxdKzFFMVExccC2L6Lyou3NKSAnJ9M=";
    };

    aarch64-linux = fetchurl {
      url = "https://files.digilent.com/Software/Waveforms/${version}/digilent.waveforms_${version}_arm64.deb";
      hash = "sha256-FP/EUD9znoepV+82P5lPVE5Jt33sxOPvS7ysODLIA0U=";
    };
  };

  package = stdenv.mkDerivation {
    pname = "digilent-waveforms";
    inherit version;

    src =
      srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
