From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evcxr: fails at runtime with "error renaming libctx.dylib" on Darwin
Date: Sat, 13 Dec 2025 16:47:42 +0000
Message-ID: <470474.c3649612951@nixpkgs.nixlore.dev>
In-Reply-To: <470474@nixpkgs.nixlore.dev>
References: <470474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470474#issuecomment-3649612951
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, seems like there might be a related error on nixos as well (if I disable mold):

```
$ nix build --impure --expr '(builtins.getFlake "github:nixos/nixpkgs/2e0977107afca75db2966c059105370da3c71da5").legacyPackages.x86_64-linux.evcxr.override {withMold=false;}'
$ ./result/bin/evcxr
Welcome to evcxr. For help, type :help
>> println!("{}", String::from("foo") + "bar");
Error: Error renaming '"/tmp/.tmpPs53O9/target/x86_64-unknown-linux-gnu/debug/deps/libctx.so"' to '"/tmp/.tmpPs53O9/target/x86_64-unknown-linux-gnu/debug/deps/libcode_1.so"': No such file or directory (os error 2)
```

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251117.89c2b23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`
