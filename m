From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routedns: 0.1.237 -> 1.0.1
Date: Wed, 02 Sep 2026 19:08:56 +0000
Message-ID: <558904.r5093937958@nixpkgs.nixlore.dev>
In-Reply-To: <558904@nixpkgs.nixlore.dev>
References: <558904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558904#pullrequestreview-5093937958
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Need to add ldflags:
```
RUN GOOS=$TARGETOS GOARCH=$TARGETARCH GOARM=${TARGETVARIANT#v} CGO_ENABLED=0 \
	go build -trimpath -ldflags="-s -w \
	-X github.com/folbricht/routedns.BuildVersion=$VERSION \
	-X github.com/folbricht/routedns.BuildCommit=$COMMIT \
	-X github.com/folbricht/routedns.BuildTime=$DATE" \
	-o /routedns ./cmd/routedns
```
