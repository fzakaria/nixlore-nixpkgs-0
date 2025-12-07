From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: incus-agent static builds with interpreter unusable on non-nix Linux VMs
Date: Sun, 07 Dec 2025 13:00:41 +0000
Message-ID: <468512.c3622001682@nixpkgs.nixlore.dev>
In-Reply-To: <468512@nixpkgs.nixlore.dev>
References: <468512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468512#issuecomment-3622001682
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation I've got to the following, which uses musl-gcc for native Linux targets, while leaving Windows targets unchanged. I've confirmed this outputs ET_EXEC binaries which work fine in a variety of Incus VM types (success on Alpine, Ubuntu & NixOS).

However, this method does not work for compiling i686 Linux targets, I think this would need proper cross compiling.

```
  incuspatched = pkgs.incus.overrideAttrs (
    final: prev: {
      nativeBuildInputs = prev.nativeBuildInputs ++ [ pkgs.musl.dev ];
      postBuild =
        builtins.replaceStrings
          [
            ''
              build_incus_agent() {
                GOOS="$1" GOARCH="$2" CGO_ENABLED=0 \
                go build -ldflags="-s" -tags=agent,netgo \
                  -o "$out/share/agent/incus-agent.$1.$3" ./cmd/incus-agent
              }
            ''
            ''build_incus_agent linux   386    i686''
          ]
          [
            ''
              build_incus_agent_windows() {
                GOOS="$1" GOARCH="$2" CGO_ENABLED=0 \
                go build -ldflags="-s" -tags=agent,netgo \
                  -o "$out/share/agent/incus-agent.$1.$3" ./cmd/incus-agent
              }
              build_incus_agent_linux() {
                CC=musl-gcc \
                GOOS="$1" GOARCH="$2" \
                go build -tags=agent,netgo \
                  -ldflags '-s -linkmode external -extldflags "-static"' \
                  -o "$out/share/agent/incus-agent.$1.$3" ./cmd/incus-agent
              }
              build_incus_agent() {
                build_incus_agent_$1 $@
              }
            ''
            ''''
          ]
          prev.postBuild;
    }
  );
```
