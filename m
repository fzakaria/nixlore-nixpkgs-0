From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hammerspoon: init at 1.1.0
Date: Sun, 18 Jan 2026 00:44:37 +0000
Message-ID: <477520.c3764540038@nixpkgs.nixlore.dev>
In-Reply-To: <477520@nixpkgs.nixlore.dev>
References: <477520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477520#issuecomment-3764540038
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for not getting back sooner. I had more work than I expected to get `swbuild` working. I was able to make progress building, but it failed due to needing `intentbuilderc`, which is only available with Xcode.

I used the following command with `swbuild`.

```shell
$ swbuild build Hammerspoon.xcworkspace --target Hammerspoon --configuration Release --derivedDataPath $PWD/build --buildParametersFile $PWD/settings.json
```

`settings.json`
```json
{
  "overrides": {
    "environmentConfig": {
      "table": {
        "CODE_SIGN_IDENTITY": "-",
        "CLANG_EXPLICIT_MODULES_LIBCLANG_PATH": "/nix/store/pvjpdwvzqh94w2mwmsvylkkxfj2zf717-clang-21.1.8-lib/lib/libclang.dylib"
      }
    }
  }
}
```

Error:
```
{"kind":"targetDiagnostic","message":"Could not determine generated file paths for Intent Definition code generation: stat(/nix/store/ncbcbi6nrqraqkr41jxd5i924n14bncx-swift-build-6.2.3-lib/libexec/intentbuilderc): No such file or directory (2)","targetID":1}
```
