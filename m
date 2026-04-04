From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoclaw: 0.2.1 -> 0.2.9
Date: Sat, 04 Apr 2026 09:41:19 +0000
Message-ID: <506542.c4186849238@nixpkgs.nixlore.dev>
In-Reply-To: <506542@nixpkgs.nixlore.dev>
References: <506542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506542#issuecomment-4186849238
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, `olm` does have known vulnerabilities:
```
error: Refusing to evaluate package 'olm-3.2.16' ... because it is marked as insecure
```
But since `picoclaw` refuses to build without `olm` as of the latest version. How should we handle this?
```
error: Cannot build '/nix/store/l6h7hq7rw4arnq255bihddzb7fn21qsq-picoclaw-0.2.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1ic8xvrznfkixc212pk9m7fb5k9m86gk-picoclaw-0.2.5
       Last 25 log lines:
       > go: downloading github.com/tidwall/match v1.2.0
       > go: downloading github.com/valyala/fastjson v1.6.10
       > go: downloading github.com/vmihailenco/tagparser/v2 v2.0.0
       > go: downloading github.com/mattn/go-sqlite3 v1.14.34
       > go: downloading filippo.io/edwards25519 v1.2.0
       > go: downloading github.com/andybalholm/brotli v1.2.0
       > go: downloading github.com/valyala/bytebufferpool v1.0.0
       > go: downloading github.com/segmentio/asm v1.1.3
       > go: downloading go.opentelemetry.io/otel/trace v1.35.0
       > go: downloading github.com/go-logr/logr v1.4.3
       > go: downloading go.opentelemetry.io/otel/metric v1.35.0
       > go: downloading github.com/go-logr/stdr v1.2.2
       > go: downloading go.opentelemetry.io/auto/sdk v1.1.0
       > go: downloading github.com/gogo/protobuf v1.3.2
       > go: downloading modernc.org/libc v1.70.0
       > go: downloading modernc.org/memory v1.11.0
       > go: downloading github.com/dustin/go-humanize v1.0.1
       > go: downloading modernc.org/mathutil v1.7.1
       > go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
       > Building subPackage ./cmd/picoclaw
       > # maunium.net/go/mautrix/crypto/libolm
       > ../go/pkg/mod/maunium.net/go/mautrix@v0.26.4/crypto/libolm/session.go:10:11: fatal error: olm/olm.h: No such file or directory
       >    10 | // #include <olm/olm.h>
       >       |           ^~~~~~~~~~~
       > compilation terminated.
       For full logs, run:
         nix log /nix/store/l6h7hq7rw4arnq255bihddzb7fn21qsq-picoclaw-0.2.5.drv
```
