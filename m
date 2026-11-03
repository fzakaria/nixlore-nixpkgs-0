From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built binaries are not PIEs
Date: Tue, 03 Nov 2026 20:09:06 +0000
Message-ID: <582185.c6614288424@nixpkgs.nixlore.dev>
In-Reply-To: <582185@nixpkgs.nixlore.dev>
References: <582185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582185#issuecomment-6614288424
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supposing the idea in #582800 is implemented, this is my preliminary guess at what the needed flags for each case would look like.

### Dynamic/`CGO_ENABLED=1`:
`-buildmode=pie` should be sufficient. Binaries are already dynamically loaded so not much would change.

### Dynamic/`CGO_ENABLED=0`:
`-buildmode=pie` would be sufficient for many cases, but at the cost of making the binary dynamically loaded (which would be fine).

Some architectures don't support PIE internal linking, so we have to detect those platforms and not pass the flag. One option could be to have an allow-list of GOOS/GOARCH which applies the flag, but that would be annoying to maintain. The list can be sourced from [`InternalLinkPIESupported`](https://go.dev/src/internal/platform/supported.go).

ref. https://github.com/golang/go/issues/64875

### Static/`CGO_ENABLED=1`:
The flag soup from the blog-post is probably fine, that's what it's all about: `-buildmode=pie -ldflags '-linkmode external -extldflags "-static-pie"'`. I think we also need `'-linkmode external'` in all cases anyway to let it statically link.

### Static/`CGO_ENABLED=0`:
Unlike dynamic, being dynamically loaded isn't an option, so we would have the externally link. But external linking would require CGo to be enabled (barring use of the bug described above), so I believe this case just can't be supported, both for native and cross.

ref. #465283
