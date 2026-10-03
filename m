From: "truita" <truita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zine-ssg: init at 0.14.1
Date: Sat, 03 Oct 2026 10:27:07 +0000
Message-ID: <533116.c5968272209@nixpkgs.nixlore.dev>
In-Reply-To: <533116@nixpkgs.nixlore.dev>
References: <533116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533116#issuecomment-5968272209
X-GitHub-Login: truita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have uploaded my latest changes, however zine now **does not build**. I think this is due to the changes made to `translate-c` between versions. I will try to take a look at it later but I leave the error here if any ideas pop up:

```
zig-pkg/aro-0.0.0-JSD1QoXINgDHR5zwZF9brvI0kmpe5kI1uhYvxDSm2cWa/build/generate_def.zig:427:41: error: expected optional type, found 'generate_def.DafsaBuilder.UncheckedNode'
            db.unchecked_nodes.getLast().?.child;
            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
zig-pkg/aro-0.0.0-JSD1QoXINgDHR5zwZF9brvI0kmpe5kI1uhYvxDSm2cWa/build/generate_def.zig:343:27: note: struct declared here
    const UncheckedNode = struct {
                          ^~~~~~
referenced by:
    main: zig-pkg/aro-0.0.0-JSD1QoXINgDHR5zwZF9brvI0kmpe5kI1uhYvxDSm2cWa/build/generate_def.zig:80:27
    callMain [inlined]: /nix/store/3swwykg6la02jblm03z3s4fxhiqdmpsm-zig-0.17.0/lib/zig/std/start.zig:789:88
    callMainWithArgs [inlined]: /nix/store/3swwykg6la02jblm03z3s4fxhiqdmpsm-zig-0.17.0/lib/zig/std/start.zig:729:20
    posixCallMainAndExit: /nix/store/3swwykg6la02jblm03z3s4fxhiqdmpsm-zig-0.17.0/lib/zig/std/start.zig:681:38
    2 reference(s) hidden; use '-freference-trace=6' to see all references
error: 1 compilation errors
failed command: /nix/store/3swwykg6la02jblm03z3s4fxhiqdmpsm-zig-0.17.0/bin/zig build-exe -fsingle-threaded -Mroot=zig-pkg/aro-0.0.0-JSD1QoXINgDHR5zwZF9brvI0kmpe5kI1uhYvxDSm2cWa/build/generate_def.zig --cache-dir .zig-cache --global-cache-dir /build/tmp.cdV3dGxJ4N --build-root . --name generate-def --zig-lib-dir /nix/store/3swwykg6la02jblm03z3s4fxhiqdmpsm-zig-0.17.0/lib/zig/ --listen=-
```

Fails on both aarch64-darwin and x86_64-linux
