From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-swag: 1.16.4 -> 1.16.5
Date: Thu, 17 Jul 2025 14:55:47 +0000
Message-ID: <426021.c3084392714@nixpkgs.nixlore.dev>
In-Reply-To: <426021@nixpkgs.nixlore.dev>
References: <426021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426021#issuecomment-3084392714
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I’d assume this is a bug in go-swag?

```
2025/07/17 14:53:39 Generate swagger docs....
2025/07/17 14:53:39 Generate general API Info, search dir:./
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x18 pc=0x4af7f4]

goroutine 1 [running]:
github.com/swaggo/swag.getFuncDoc({0x5b2460?, 0x400033f680})
        github.com/swaggo/swag/parser.go:1063 +0x174
github.com/swaggo/swag.getFuncDoc({0x5b2660?, 0x400033d400})
        github.com/swaggo/swag/parser.go:1056 +0xa8
github.com/swaggo/swag.(*Parser).ParseRouterAPIInfo(0x4000001560, 0x40003711c0)
        github.com/swaggo/swag/parser.go:1089 +0xb0
github.com/swaggo/swag.(*PackagesDefinitions).RangeFiles(0x400027a570, 0x4000773770)
        github.com/swaggo/swag/packages.go:107 +0x2c8
github.com/swaggo/swag.(*Parser).ParseAPIMultiSearchDir(0x4000001560, {0x4000278a80, 0x1, 0x0?}, {0xffffffffe139, 0xd}, 0x64)
        github.com/swaggo/swag/parser.go:458 +0x49c
github.com/swaggo/swag/gen.(*Gen).Build(0x400027a390, 0x4000198780)
        github.com/swaggo/swag/gen/gen.go:221 +0x5ec
main.initAction(0x4000274bc0)
        github.com/swaggo/swag/cmd/swag/main.go:242 +0x7cc
github.com/urfave/cli/v2.(*Command).Run(0x40000010e0, 0x40002740c0)
        github.com/urfave/cli/v2@v2.3.0/command.go:163 +0x4cc
github.com/urfave/cli/v2.(*App).RunContext(0x40000c5520, {0x75d4a0, 0xbdab60}, {0x4000020240, 0x6, 0x6})
        github.com/urfave/cli/v2@v2.3.0/app.go:313 +0x854
github.com/urfave/cli/v2.(*App).Run(...)
        github.com/urfave/cli/v2@v2.3.0/app.go:224
main.main()
        github.com/swaggo/swag/cmd/swag/main.go:332 +0x544
```
