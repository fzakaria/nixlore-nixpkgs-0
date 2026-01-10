From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.211.1 -> 0.300.3
Date: Sat, 10 Jan 2026 12:34:19 +0000
Message-ID: <478712.c3732564370@nixpkgs.nixlore.dev>
In-Reply-To: <478712@nixpkgs.nixlore.dev>
References: <478712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478712#issuecomment-3732564370
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue: The downloaded github archive for evcc 0.300.3 has an inconsistent vendor directory that doesn't match go.mod.

When using go list -mod=vendor or running go generate on the tarball, Go fails with. This does not occur when checking out the release version.

```
go: inconsistent vendoring in /build/source:
    dario.cat/mergo@v1.0.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
    ....
```
