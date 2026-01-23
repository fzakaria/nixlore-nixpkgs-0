From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only limited node dependencies
Date: Fri, 23 Jan 2026 11:33:16 +0000
Message-ID: <483037.c3789832648@nixpkgs.nixlore.dev>
In-Reply-To: <483037@nixpkgs.nixlore.dev>
References: <483037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483037#issuecomment-3789832648
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opencode runs on x86_64-linux and aarch64-linux, and the size of the node_modules output looks better:

```bash
❯ nix build --print-out-paths --builders "" .#opencode
/nix/store/wsxjnis62x2g50xc203dl91lixrc4p99-opencode-1.1.30
❯ /nix/store/wsxjnis62x2g50xc203dl91lixrc4p99-opencode-1.1.30/bin/opencode
❯ nix build --print-out-paths --builders "" .#opencode
/nix/store/wsxjnis62x2g50xc203dl91lixrc4p99-opencode-1.1.30
❯ nix-store -qd /nix/store/wsxjnis62x2g50xc203dl91lixrc4p99-opencode-1.1.30
/nix/store/cw5qiddb2ibx7l1yv24fi2kljrgvhz6a-opencode-1.1.30.drv
❯ nix-store -qR /nix/store/cw5qiddb2ibx7l1yv24fi2kljrgvhz6a-opencode-1.1.30.drv | grep node_modules
/nix/store/5r66ib4pmqlvrxmbgkalsk6akl40v7p5-opencode-node_modules-1.1.30.drv
/nix/store/6sqzgjw7apbk492ljzxczfmzx0phaanx-models-dev-node_modules-0-unstable-2026-01-17.drv
❯ nix-store -q --outputs /nix/store/5r66ib4pmqlvrxmbgkalsk6akl40v7p5-opencode-node_modules-1.1.30.drv
/nix/store/5fsqplw3846bj62hzmnx6cbi5d8pfhk8-opencode-node_modules-1.1.30
❯ nix path-info -Sh /nix/store/5fsqplw3846bj62hzmnx6cbi5d8pfhk8-opencode-node_modules-1.1.30
/nix/store/5fsqplw3846bj62hzmnx6cbi5d8pfhk8-opencode-node_modules-1.1.30	   1.2 GiB
```

@xiaoxiangmoe would this be good enough for the desktop? Even if not, perhaps worth merging to fix the Hydra build and then we can fix further from there.
