From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Sat, 15 Nov 2025 14:26:01 +0000
Message-ID: <461064.c3536536957@nixpkgs.nixlore.dev>
In-Reply-To: <461064@nixpkgs.nixlore.dev>
References: <461064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461064#issuecomment-3536536957
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with all three (#437307, #461569, #436579), there are still somehow three protobuf versions:

```text
$ nix-store -q -R /nix/store/zxjhqhix0xd3a7m3h1f8wqacih883yrb-frigate-0.16.1.drv | grep protobuf
/nix/store/41s84g5y48afa0w1df9rjz6sny3k464r-protobuf-32.0.drv
/nix/store/kg552fi1chha55fc7gfyyf4niijgisri-protobuf-31.1.drv
/nix/store/kzwn87v26n4y21hqwjg6iv45547kfam7-protobuf-6.32.0.tar.gz.drv
/nix/store/za8zdmi7p6xghwdv7ii48cikljngj1h7-python3.12-protobuf-6.32.0.drv
/nix/store/cvfw3sgqvc4gk18ycqyz9sdv19firq09-protobuf.drv

$ nix why-depends /nix/store/zxjhqhix0xd3a7m3h1f8wqacih883yrb-frigate-0.16.1.drv /nix/store/kzwn87v26n4y21hqwjg6iv45547kfam7-protobuf-6.32.0.tar.gz.drv
/nix/store/zxjhqhix0xd3a7m3h1f8wqacih883yrb-frigate-0.16.1.drv
└───/nix/store/bf7rs41nmsac553j5xlds5yfqk1x4wq8-python3.12-google-generativeai-0.8.5.drv
    └───/nix/store/za8zdmi7p6xghwdv7ii48cikljngj1h7-python3.12-protobuf-6.32.0.drv
        └───/nix/store/kzwn87v26n4y21hqwjg6iv45547kfam7-protobuf-6.32.0.tar.gz.drv

$ nix why-depends /nix/store/zxjhqhix0xd3a7m3h1f8wqacih883yrb-frigate-0.16.1.drv /nix/store/kg552fi1chha55fc7gfyyf4niijgisri-protobuf-31.1.drv         
/nix/store/zxjhqhix0xd3a7m3h1f8wqacih883yrb-frigate-0.16.1.drv
└───/nix/store/456s5r2l11bsjjvp6z0l8rxgw2rqbmmv-python3.12-transformers-4.56.1.drv
    └───/nix/store/b5fppkcd3fc0iqrx51yrswh200nxryyg-python3.12-tokenizers-0.22.0.drv
        └───/nix/store/00w8d18yspsshn433r27sj98f00d9xl7-python3.12-datasets-4.0.0.drv
            └───/nix/store/r2x3bhncf53na4calqs9w70k9wgi3680-python3.12-pyarrow-22.0.0.drv
                └───/nix/store/p0fpw6y8i1kwa5y9q34j546fqxwgmcnw-arrow-cpp-22.0.0.drv
                    └───/nix/store/bhxmr3vpi3qrlzyb42lnfnynzmanw3b3-google-cloud-cpp-2.38.0.drv
                        └───/nix/store/kg552fi1chha55fc7gfyyf4niijgisri-protobuf-31.1.drv

$ nix why-depends /nix/store/zxjhqhix0xd3a7m3h1f8wqacih883yrb-frigate-0.16.1.drv /nix/store/41s84g5y48afa0w1df9rjz6sny3k464r-protobuf-32.0.drv
/nix/store/zxjhqhix0xd3a7m3h1f8wqacih883yrb-frigate-0.16.1.drv
└───/nix/store/addn8xdhh6f7xab8mqmc4ii4zpw4zawl-opencv-4.12.0.drv
    └───/nix/store/41s84g5y48afa0w1df9rjz6sny3k464r-protobuf-32.0.drv
```

So there still seems to be room for a ZHF PR...

(I don’t know if it still segfaults because building all this stuff takes very long on my laptop.)
