From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Mon, 13 Oct 2025 11:37:20 +0000
Message-ID: <445213.c3397150323@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3397150323
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann do you mind looking at the following two build logs for HLS failures?

- https://hydra.nixos.org/build/309812564/nixlog/158
- https://hydra.nixos.org/build/309812262/nixlog/194

These are both failing with:

```
/nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux/setup: line 1759: ./Setup: Text file busy
```

Happens in the configure phase. Testing locally seems like this is flakiness - I can't reproduce them, these build fine for me.

Is this a known issue, where I should just retrigger the job on hydra? Or is this something new?
