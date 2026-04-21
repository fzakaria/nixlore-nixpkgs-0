From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pkgs.formats.toml:_cryptic_=E2=80=9CError_writing_TOML:_une?= =?utf-8?q?xpected_primitive_type_=E2=80=A6=E2=80=9D_when_list_mixes_strin?= =?utf-8?q?gs_and_attrsets_(yj_backend)?=
Date: Tue, 21 Apr 2026 08:54:09 +0000
Message-ID: <511970.c4287197195@nixpkgs.nixlore.dev>
In-Reply-To: <511970@nixpkgs.nixlore.dev>
References: <511970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511970#issuecomment-4287197195
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `yj` backend switch introduced a similar error for me, except unfortunately i can't even get a stack origin from it.

```
❯ nix log /nix/store/ni8p5n1925ydd96mr3lqmwllp1mcgggm-helix-languages-config.drv
panic: eTable: unhandled reflect.Value Kind: string [recovered, repanicked]

goroutine 1 [running]:
github.com/BurntSushi/toml.(*Encoder).safeEncode.func1()
        github.com/BurntSushi/toml@v1.1.0/encode.go:131 +0x7c
panic({0x104e7a340?, 0x39374aa38d0?})
        runtime/panic.go:860 +0x12c
github.com/BurntSushi/toml.(*Encoder).eMapOrStruct(0x39374a31dd8, {0x39374aa4760, 0x2, 0x2}, {0x104e801a0?, 0x39374aa45d0?, 0x104f82800?}, 0x0)
        github.com/BurntSushi/toml@v1.1.0/encode.go:329 +0xec
github.com/BurntSushi/toml.(*Encoder).eArrayOfTables(0x39374a31dd8, {0x39374aa4760, 0x2, 0x2}, {0x104e78c60?, 0x39374ac2710?, 0x400a31101?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:304 +0x1d8
github.com/BurntSushi/toml.(*Encoder).encode(0x39374a31dd8, {0x39374aa4760, 0x2, 0x2}, {0x104e78c60?, 0x39374ac2710?, 0x104e78ae0?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:164 +0x2d8
github.com/BurntSushi/toml.(*Encoder).eStruct.func2({0x39374b42840?, 0x2, 0x39374ac0420?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:479 +0x2d0
github.com/BurntSushi/toml.(*Encoder).eStruct(0x39374a31dd8, {0x39374aa3070, 0x1, 0x1}, {0x39374ac0420?, 0x39374ac2700?, 0x39374a31501?}, 0x0)
        github.com/BurntSushi/toml@v1.1.0/encode.go:488 +0x19c
github.com/BurntSushi/toml.(*Encoder).eMapOrStruct(0x39374a31dd8, {0x39374aa3070, 0x1, 0x1}, {0x104e801a0?, 0x39374b42010?, 0x104f82800?}, 0x0)
        github.com/BurntSushi/toml@v1.1.0/encode.go:326 +0x80
github.com/BurntSushi/toml.(*Encoder).eArrayOfTables(0x39374a31dd8, {0x39374aa3070, 0x1, 0x1}, {0x104e78c60?, 0x39374aa4640?, 0x200a31601?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:304 +0x1d8
github.com/BurntSushi/toml.(*Encoder).encode(0x39374a31dd8, {0x39374aa3070, 0x1, 0x1}, {0x104e78c60?, 0x39374aa4640?, 0x104e78ae0?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:164 +0x2d8
github.com/BurntSushi/toml.(*Encoder).eStruct.func2({0x39374b426f0?, 0x2, 0x39374ac07e0?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:479 +0x2d0
github.com/BurntSushi/toml.(*Encoder).eStruct(0x39374a31dd8, {0x104ef8e80, 0x0, 0x0}, {0x39374ac07e0?, 0x39374aa4640?, 0x39374a31ae8?}, 0x0)
        github.com/BurntSushi/toml@v1.1.0/encode.go:488 +0x19c
github.com/BurntSushi/toml.(*Encoder).eMapOrStruct(0x39374a31dd8, {0x104ef8e80, 0x0, 0x0}, {0x39374ac07e0?, 0x39374aa4640?, 0x104e83ca0?}, 0x0)
        github.com/BurntSushi/toml@v1.1.0/encode.go:326 +0x80
github.com/BurntSushi/toml.(*Encoder).eTable(0x39374a31dd8, {0x104ef8e80, 0x0, 0x0}, {0x39374ac07e0?, 0x39374aa4640?, 0x0?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:318 +0x144
github.com/BurntSushi/toml.(*Encoder).encode(0x39374a31dd8, {0x104ef8e80, 0x0, 0x0}, {0x39374ac07e0?, 0x39374aa4640?, 0x0?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:184 +0x344
github.com/BurntSushi/toml.(*Encoder).safeEncode(0x39374ac27c0?, {0x104ef8e80?, 0xf0000000000001?, 0x39374ac27c0?}, {0x39374ac07e0?, 0x39374aa4640?, 0x0?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:134 +0x54
github.com/BurntSushi/toml.(*Encoder).Encode(0x39374a31dd8, {0x39374ac27c0?, 0x39374aa4640?})
        github.com/BurntSushi/toml@v1.1.0/encode.go:118 +0xa4
github.com/sclevine/yj/v5/convert.TOML.Encode({0x39374a31e38?, 0x14?}, {0x104eac558, 0x39374a82030?}, {0x104e8cc60, 0x39374a9e540})
        github.com/sclevine/yj/v5/convert/toml.go:34 +0x26c
main.Run({0x104eac538, 0x39374a82028}, {0x104eac558, 0x39374a82030}, {0x104eac558, 0x39374a82038}, {0x39374aa4140?, 0x104c20b98?, 0x104eb5be8?})
        github.com/sclevine/yj/v5/main.go:71 +0x280
main.main()
        github.com/sclevine/yj/v5/main.go:43 +0x5c
```

Built with [this](https://gitlab.com/dinckelman/nix/-/raw/main/modules/common/dev/editors/helix/lsp.mod.nix) nix object
