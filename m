From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 13:08:03 +0000
Message-ID: <515614.rc3226612034@nixpkgs.nixlore.dev>
In-Reply-To: <515614.patch.59edd93aa956@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.patch.59edd93aa956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3226612034
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfyaml/package.nix b/pkgs/by-name/li/libfyaml/package.nix
> @@ -25,10 +25,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/pantoniou/libfyaml/commit/24b18e7363b336962fe160c1dc05ca57ba95783c.diff";
> +      hash = "sha256-yUoYZi4hLmaqndvnCOq1Bq/QXoX24DOZZD4+TEud55o=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/pantoniou/libfyaml/commit/9f2492ca27bb1fda64f2b12edc2da17406208b93.diff";
> +      hash = "sha256-MMiyebZsV9xI/5cQXA9F09dDNjwhkBX2+/1J1S8CR0o=";
> +    })

To fix the hash mismatch noted by @eclairevoyant (@philocalyst remember that to double-check a hash like this you need to replace it with either `""` or `lib.fakeHash`):

```suggestion
    # backport "build: don't output 'none required' to LIBM if no linker flags needed for it"
    (fetchpatch {
      url = "https://github.com/pantoniou/libfyaml/commit/24b18e7363b336962fe160c1dc05ca57ba95783c.diff";
      hash = "sha256-g5QKI4HuS8MEQ9ddIQNC0j+28Dh9zLAp5RaZX5SWBHk=";
    })
    (fetchpatch {
      url = "https://github.com/pantoniou/libfyaml/commit/9f2492ca27bb1fda64f2b12edc2da17406208b93.diff";
      hash = "sha256-E4wS+P7R3VGrBpD7swWMMi/QPTF+9rzAeEyxhbmdiwk=";
    })
```
