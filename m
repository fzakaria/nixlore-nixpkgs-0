From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 20:36:31 +0000
Message-ID: <557780.rc3887620167@nixpkgs.nixlore.dev>
In-Reply-To: <557780.patch.89d823e81ea5@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev> <557780.patch.89d823e81ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#discussion_r3887620167
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digilent-adept/package.nix b/pkgs/by-name/di/digilent-adept/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "digilent-adept";
> +  version = "2.30.1";
> +  __structuredAttrs = true;
> +
> +  src =
> +    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

You forgot finalAttrs
And, please disclose any use of AI/LLM as applicable under our current policy: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy.

```suggestion
let
  version = "2.30.1";
  srcs = {
    x86_64-linux = fetchurl {
      url = "https://files.digilent.com/Software/Adept2%20Runtime/${version}/digilent.adept.runtime_${version}_amd64.deb";
      hash = "sha256-5eUdJkDC/zTvO0NvO983g4EgsVFg1z37q4LpB3O2s3I=";
    };

    aarch64-linux = fetchurl {
      url = "https://files.digilent.com/Software/Adept2%20Runtime/${version}/digilent.adept.runtime_${version}_arm64.deb";
      hash = "sha256-jNRg4/vK+4ttctztRO3Mm6aOpy/+a7pJ4N+q1xugc5I=";
    };
  };
in
stdenv.mkDerivation {
  pname = "digilent-adept";
  inherit version;
  __structuredAttrs = true;

  src =
    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
