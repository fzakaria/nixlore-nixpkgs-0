From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] forgejo{,-lts}: fix tests with Go 1.27
Date: Thu, 05 Nov 2026 21:53:46 +0000
Message-ID: <583796.c6670533062@nixpkgs.nixlore.dev>
In-Reply-To: <583796@nixpkgs.nixlore.dev>
References: <583796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583796#issuecomment-6670533062
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as we can tell, the failure is due to

> [`compress/flate`](https://go.dev/pkg/compress/flate/)
>
> Compression speed is improved in Go 1.27. The exact encoded output from [Writer](https://go.dev/pkg/compress/flate#Writer) may be different from Go 1.26 as a result of the encoder implementation change. Since DEFLATE is the underlying compression used in [archive/zip](https://go.dev/pkg/archive/zip), [compress/gzip](https://go.dev/pkg/compress/gzip), [compress/zlib](https://go.dev/pkg/compress/zlib), and [image/png](https://go.dev/pkg/image/png), the outputs from those packages may also have changed.

https://go.dev/doc/go1.27#compressflatepkgcompressflate
