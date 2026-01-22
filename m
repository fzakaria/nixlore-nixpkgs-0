From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate: flaky build failure "can't find crate for"
Date: Thu, 22 Jan 2026 11:17:09 +0000
Message-ID: <482646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482646
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a flaky issue with crate2nix (which uses buildRustCrate under the hood). Sometimes a crate gets built but somehow the `rlib` result is invalid and I get an error like this when a crate that depends on it builds:

```
error[E0463]: can't find crate for `geom`
   --> src/backend/config/pipeline.rs:432:9
    |
432 |     use geom::Pose4dof;
    |         ^^^^ can't find crate

error: aborting due to 1 previous error
```

The `rustc` invocation does have a `geom=` in it and the `rlib` exists. If I do a `nix build --rebuild` of the derivation that creates the `geom` crate I get an error like

```
error: derivation '/nix/store/d404k9gk9i8ja6czx4gi30cdrh6zy72a-rust_geom-0.1.0.drv' may not be deterministic: output '/nix/store/g7bnim3yrn78l4by0cliirqa4zp5ca94-rust_geom-0.1.0-lib' differs from '/nix/store/g7bnim3yrn78l4by0cliirqa4zp5ca94-rust_geom-0.1.0-lib.check'
```

I've used `nix-build --check` to build the crate a couple of times and get these results, here I built it, run `ar x lib/*.rlib` and then hash the result

```

$ sha1sum a/* b/* c/*
cc4720ee05fe866fa3f64db5494836d290f01e58  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.00.rcgu.o
42436232f4505f30e75b2e8c38bcf12094dee202  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.01.rcgu.o
e5cf16b05e640049db67ac6e33b891e9df12e5cc  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.02.rcgu.o
94f2927cfb6b6ab8c96b51c70d7c2a27cdd387cf  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.03.rcgu.o
ad6a385a9b5f0f101aeda202ad7e685605251923  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.04.rcgu.o
09c32462a48cf170e1c297152aab38ce379aa083  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.05.rcgu.o
996f182c778ff58741040676e36e3e36b224ecdb  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.06.rcgu.o
e9baa0a31bc68f4faec6a5dcdf38e011d0daab47  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.07.rcgu.o
991d1f28f3acb3aa74681304ff92661750df5b0e  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.08.rcgu.o
8ec83d2974ab3bb589e01d1788bfdc40fa6b1b3b  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.09.rcgu.o
4172798c4c850f68752d36c3f2a6ce5d442859b7  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.10.rcgu.o
24afe3156203ef47a8b2fbde9803f150cb4ee914  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.11.rcgu.o
cfd130cf5d21f442ee4d9a7eecc179fef4e4a1e3  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.12.rcgu.o
bd45fe0f525e16c6c9ffa872ec1a40abae42c8db  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.13.rcgu.o
1228fa1d6ed9457e0e8ad6059f13d06e866baee0  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.14.rcgu.o
e2f58c85882c54497b0a8eea9b824e17731573c1  a/geom-5806a5e26c.geom.34d511eaec015ea-cgu.15.rcgu.o
53858410a2bc74b19e19e8f2a6f87be1e4069cd3  a/lib.rmeta
dccc4220d94f9249e763bf280b2bb7a2672a7b70  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.00.rcgu.o
d6766b6be663b08daee6a4a668cb5687eabeaf54  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.01.rcgu.o
8a1d4582e6ec0ca4aaf13a5aa8a9a5cf46d978d5  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.02.rcgu.o
dcea00400ebfa160d4b9de9f9762bc285649a964  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.03.rcgu.o
c9300a7b2cc5068c3cb6fd396f5f118f70871082  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.04.rcgu.o
13d594c20703a52eab14e15e6be317be88da91c0  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.05.rcgu.o
a713e46cc08ee3a6fae6135a8f72fe50ba677b9a  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.06.rcgu.o
6efa96ee23297384247607a0fac15c612f789c10  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.07.rcgu.o
55a4aa718fbcb4ae9b2ad7c298b8955de9e2a5dd  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.08.rcgu.o
14f1e8d058c98f981c2ae9f132daedf075f42d8e  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.09.rcgu.o
16d61e6654dcd94eb3e6c9d688ec97cf1fbb9bdd  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.10.rcgu.o
8199f00aceec24bc0ceebd195085a3112bc5d74b  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.11.rcgu.o
2ceaea4164d0d937e49f5e78c99c57bdf986e768  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.12.rcgu.o
7c6d8f8e625fda1b6b3f0d29485906e318e37e33  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.13.rcgu.o
0f18d4d78ead289230b8f782f9064a2415a0a66a  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.14.rcgu.o
fa836144cb60417f8c40f92dabfa9b7491a43a40  b/geom-5806a5e26c.geom.34d511eaec015ea-cgu.15.rcgu.o
18610b55f549751843c0cb601320bba47e3ac032  b/lib.rmeta
dccc4220d94f9249e763bf280b2bb7a2672a7b70  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.00.rcgu.o
d6766b6be663b08daee6a4a668cb5687eabeaf54  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.01.rcgu.o
8a1d4582e6ec0ca4aaf13a5aa8a9a5cf46d978d5  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.02.rcgu.o
dcea00400ebfa160d4b9de9f9762bc285649a964  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.03.rcgu.o
c9300a7b2cc5068c3cb6fd396f5f118f70871082  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.04.rcgu.o
13d594c20703a52eab14e15e6be317be88da91c0  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.05.rcgu.o
a713e46cc08ee3a6fae6135a8f72fe50ba677b9a  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.06.rcgu.o
6efa96ee23297384247607a0fac15c612f789c10  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.07.rcgu.o
55a4aa718fbcb4ae9b2ad7c298b8955de9e2a5dd  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.08.rcgu.o
14f1e8d058c98f981c2ae9f132daedf075f42d8e  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.09.rcgu.o
16d61e6654dcd94eb3e6c9d688ec97cf1fbb9bdd  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.10.rcgu.o
8199f00aceec24bc0ceebd195085a3112bc5d74b  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.11.rcgu.o
2ceaea4164d0d937e49f5e78c99c57bdf986e768  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.12.rcgu.o
7c6d8f8e625fda1b6b3f0d29485906e318e37e33  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.13.rcgu.o
0f18d4d78ead289230b8f782f9064a2415a0a66a  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.14.rcgu.o
fa836144cb60417f8c40f92dabfa9b7491a43a40  c/geom-5806a5e26c.geom.34d511eaec015ea-cgu.15.rcgu.o
18610b55f549751843c0cb601320bba47e3ac032  c/lib.rmeta
```

So it seems it built reproducibly twice but not the first time (a is the one that causes the "can't find crate" error). I checked the build logs and don't see anything weird.


Bit stuck on this so opening this issue to see if anyone else has similar issues

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482646
