From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: set CGO_ENABLED=0
Date: Mon, 19 Jan 2026 23:49:19 +0000
Message-ID: <481234.c3770466808@nixpkgs.nixlore.dev>
In-Reply-To: <481234@nixpkgs.nixlore.dev>
References: <481234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481234#issuecomment-3770466808
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao 

I checked sing-box source and the only two CGO sensitive DNS resolver cases are Darwin config reading via **libresolv** when CGO is on (see [resolv_darwin_cgo.go](https://github.com/SagerNet/sing-box/blob/v1.12.16/dns/transport/local/resolv_darwin_cgo.go)) versus the generic resolv.conf parser when CGO is off (see [resolv_unix.go](https://github.com/SagerNet/sing-box/blob/v1.12.16/dns/transport/local/resolv_unix.go)), and the platform TUN fallback path that uses `net.Resolver`, which is CGO sensitive in Go (see [local_fallback.go](https://github.com/SagerNet/sing-box/blob/v1.12.16/dns/transport/local/local_fallback.go)).
Outside of these, local DNS in v1.12.16 reads `/etc/resolv.conf` and does not depend on CGO.

I still think disabling CGO in nixpkgs is reasonable because it removes the glibc/NSS runtime dependency, keeps the closure smaller, __avoids rebuilds on glibc updates__, and makes cross builds and reproducibility easier. If users need CGO-only features like embedded Tor or the CGO resolver behavior, they can opt into a CGO-enabled build.
