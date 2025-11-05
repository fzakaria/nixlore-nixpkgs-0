From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages.rocblas: unnecessary reference to tensile in output
Date: Wed, 05 Nov 2025 03:18:13 +0000
Message-ID: <458707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458707
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix why-depends --precise .#gfx1030.llama-cpp /nix/store/z6rlfl6h2v1cnwkja7azg76j5m0gspim-python3.13-pandas-2.3.1
/nix/store/fwhvk8rsjlrgihp3v2az2zdszpkjw63z-llama-cpp-6908
└───lib/libggml-hip.so: …7r-hipblas-6.4.3/lib:/nix/store/zggwlwji0jca2cvhgl4ick7l3fwlwsfb-rocblas-gfx1030-6.4.3/lib:/nix/…
    → /nix/store/zggwlwji0jca2cvhgl4ick7l3fwlwsfb-rocblas-gfx1030-6.4.3
    └───lib/librocblas.so.4.4.60403: …3_lT4_lT_li.Error in /nix/store/4p1hr2lb6sc03fanj9h8dbdqwv8z0f32-python3.13-tensile-6.4-unstable…
        → /nix/store/4p1hr2lb6sc03fanj9h8dbdqwv8z0f32-python3.13-tensile-6.4-unstable-2025-06-12
        └───bin/.Tensile-wrapped: …3.13/site-packages','/nix/store/z6rlfl6h2v1cnwkja7azg76j5m0gspim-python3.13-pandas-2.3.1/lib/pyt…
            → /nix/store/z6rlfl6h2v1cnwkja7azg76j5m0gspim-python3.13-pandas-2.3.1
```

rocblas has a ref to tensile which refers to multiple python packages and increases rocblas's closure size somewhat. We should remove the tensile reference since that's supposed to be a build time only dep.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458707
