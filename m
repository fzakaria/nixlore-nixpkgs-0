From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{triton,torch}: fix eval on unsupported systems
Date: Sun, 04 Oct 2026 22:23:19 +0000
Message-ID: <570304.rc4179591790@nixpkgs.nixlore.dev>
In-Reply-To: <570304.patch.97120869119a@nixpkgs.nixlore.dev>
References: <570304@nixpkgs.nixlore.dev> <570304.patch.97120869119a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570304#discussion_r4179591790
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -69,7 +69,7 @@
>    hypothesis,
>    psutil,
>    # ROCm build and `torch.compile` requires `triton`
> -  tritonSupport ? (!stdenv.hostPlatform.isDarwin),
> +  tritonSupport ? (!stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform triton),

```suggestion
  tritonSupport ? (lib.meta.availableOn stdenv.hostPlatform triton),
```
This can be simplified now if I'm not wrong.
