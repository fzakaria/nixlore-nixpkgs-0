From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: incus-agent static builds with interpreter unusable on non-nix Linux VMs
Date: Sat, 06 Dec 2025 22:02:09 +0000
Message-ID: <468512.c3621280097@nixpkgs.nixlore.dev>
In-Reply-To: <468512@nixpkgs.nixlore.dev>
References: <468512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468512#issuecomment-3621280097
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the static builds are not static enough, as the binaries are still `ET_DYN`. The binaries in IncusOS are `ET_EXEC` and therefore don't have an `.interp` section at all.

I've been able to (manually) compile the agent to be `ET_EXEC` with the following, although i've not been able to hotpatch it into the derivation yet (seems like some glibc overlap causing undefined references)

```
CGO_LDFLAGS="-L$(nix eval --raw nixpkgs#musl.outPath)/lib" GOARCH=amd64 go build -ldflags '-linkmode external -extldflags "-static"' -o incus-agent.linux.x86_64 -tags=agent,netgo github.com/lxc/incus/v6/cmd/incus-agent
```

This brings in a musl build-time dependency.
