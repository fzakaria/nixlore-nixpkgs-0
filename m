From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geoarrow-rust-core: 0.6.1 -> 0.6.2
Date: Mon, 25 May 2026 00:32:26 +0000
Message-ID: <522234.c4530681755@nixpkgs.nixlore.dev>
In-Reply-To: <522234@nixpkgs.nixlore.dev>
References: <522234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522234#issuecomment-4530681755
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GaetanLepage 

Seems like have to add the patch to fix the version inconsistency incase this is updated to v0.6.2 as I did earlier [c.f](https://github.com/NixOS/nixpkgs/compare/d34143a820700dde224470c8f1d32faa670dec19..522633676b3f6a0c9661ba9060f73fe509351175) ? 

```
# build version is v0.6.2
/nix/store/asnk1jwl9hmwy9l3j8r2b6fpsnn9226f-python3.13-geoarrow-rust-io-0.6.2

# however the package distribution version is incorrect still at v.0.6.1
> lsd -l -a ./result/lib/python3.13/site-packages
dr-xr-xr-x root root 4.0 KB Wed Dec 31 18:00:01 1969  geoarrow
dr-xr-xr-x root root 4.0 KB Wed Dec 31 18:00:01 1969  geoarrow_rust_io-0.6.1.dist-info
```

Also the ``passthru.tests`` also seems to be failing, will check and create a separate PR to fix these, seems like I have missed to add some test dependencies.
