From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] apptainer: 1.4.5 -> 1.5.0
Date: Fri, 08 May 2026 02:33:17 +0000
Message-ID: <517848.r4249083167@nixpkgs.nixlore.dev>
In-Reply-To: <517848@nixpkgs.nixlore.dev>
References: <517848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517848#pullrequestreview-4249083167
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Both image building and running works perfectly on my x86_64 NixOS desktop.

```bash
nix build github:NixOS/nixpkgs/refs/pull/517848/head#apptainer.tests.image-hello-cowsay --no-link --print-out-paths -L
nix run github:NixOS/nixpkgs/refs/pull/517848/head#apptainer -- exec "$(nix build github:NixOS/nixpkgs/refs/pull/517848/head#apptainer.tests.image-hello-cowsay --no-link --print-out-paths)" hello
```

I verified the `src.hash` change manually with
```console
$ nix-prefetch-github --rev v1.5.0 apptainer apptainer
{
    "owner": "apptainer",
    "repo": "apptainer",
    "rev": "6ba2987f41573b02280a7026c55428752a9cc9d3",
    "hash": "sha256-zx3NPuwz3ZNJeYw4CG1/q8uwbGpA7G1/hvw6VmoCNkg="
}
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
