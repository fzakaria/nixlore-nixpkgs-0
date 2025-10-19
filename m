From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx.cscheds: switch to make packaging
Date: Sun, 19 Oct 2025 19:55:53 +0000
Message-ID: <453541.r3354649649@nixpkgs.nixlore.dev>
In-Reply-To: <453541@nixpkgs.nixlore.dev>
References: <453541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453541#pullrequestreview-3354649649
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this!

We can drop `lib`, `jq` and `protobuf` in `scx_cscheds.nix`, since they are no longer used. Same thing about `finalAttrs`.

Both the rust and c scheds build fine, but `scx.full` fails to build. This should fix it:
```diff
# scx_full.nix
- cp ${scx.rustscheds}/bin/* ${placeholder "bin"}/bin/
+ cp ${scx.rustscheds}/bin/* $out/bin/
```
