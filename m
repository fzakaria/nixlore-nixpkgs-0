From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openapv: cache.nixos.org has hash mismatch for aarch64-linux
Date: Thu, 18 Jun 2026 19:47:06 +0000
Message-ID: <533028.c4745585788@nixpkgs.nixlore.dev>
In-Reply-To: <533028@nixpkgs.nixlore.dev>
References: <533028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533028#issuecomment-4745585788
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the result of the local build match either version of the hash, by any chance?

The build succeeded so I can only assume that yea the hash matches what it expects.
Here if this helps:
```bash
> nix build nixpkgs#openapv --system aarch64-linux --fallback --print-out-paths
/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2

> nix path-info /nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2 --json
warning: '--json' without '--json-format' is deprecated; please specify '--json-format 1' or '--json-format 2'. This will become an error in a future release.
{
  "/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2": {
    "ca": null,
    "deriver": "/nix/store/vs54mqzappcs18scbgam9lf9r8zkmxqd-openapv-0.2.1.2.drv",
    "narHash": "sha256-PohT+h/905Ur6UJHVJZEjHPt/O9saQaoil5YIpEAWr0=",
    "narSize": 797328,
    "references": [
      "/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2",
      "/nix/store/1bdzriipn18184zpwh2lfdabk2gqcgxn-glibc-2.42-61"
    ],
    "registrationTime": 1781811815,
    "signatures": [],
    "storeDir": "/nix/store",
    "ultimate": true,
    "version": 1
  }
}
```
I am hearing from matrix that hydra had some issues with wrong nar hashes in the past and this will likely be resolved with time. The build doesn't take too long you might just want to do it locally til then.
