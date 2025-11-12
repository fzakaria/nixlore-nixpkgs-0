From: "er0k" <er0k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-vault: 7.6.5 -> 7.7.9
Date: Wed, 12 Nov 2025 19:35:29 +0000
Message-ID: <460804.c3523588130@nixpkgs.nixlore.dev>
In-Reply-To: <460804@nixpkgs.nixlore.dev>
References: <460804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460804#issuecomment-3523588130
X-GitHub-Login: er0k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version [7.7.0](https://github.com/ByteNess/aws-vault/compare/v7.6.5...v7.7.0) I can't get this building on Darwin. I keep running into errors like
```
error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/O96FC9HB00Q9/Darwin-2FKJ18J5EDKYP.pcm': 'No such file or directory'
cgo-builtin-prolog:1:10: fatal error: could not build module 'Darwin'
    1 | #include <stddef.h>
```
I think it is related to the addition of [go-touchid](https://github.com/lox/go-touchid) as a dependency, which uses [LocalAuthentication](https://developer.apple.com/documentation/localauthentication) headers from Apple's SDK. I've tried adding the various CGO [CFLAGS and LDFLAGS](https://github.com/lox/go-touchid/blob/master/touchid.go#L4-L8) without success.

@mbevc1 / @NixOS/darwin-maintainers : any help would be greatly appreciated :pray:
