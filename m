From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add ecdsa-sha2-nistp384 host key
Date: Mon, 07 Dec 2026 22:12:48 +0000
Message-ID: <598101.c7497770368@nixpkgs.nixlore.dev>
In-Reply-To: <598101@nixpkgs.nixlore.dev>
References: <598101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598101#issuecomment-7497770368
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of a few things.

### Slows down first boot.

Since first boot involves generating the host keys. Only RSA is significant here, and even then, not so much.

| Key | Runs | Min | Median | Mean | Stddev | P95 | Max | Relative |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `ecdsa:256` | 5 | 2.69 ms | 2.85 ms | 2.82 ms | 0.09 ms | 2.91 ms | 2.91 ms | 1.00x |
| `ecdsa:521` | 5 | 2.83 ms | 2.85 ms | 2.89 ms | 0.09 ms | 3.01 ms | 3.04 ms | 1.00x |
| `ed25519` | 5 | 2.69 ms | 2.89 ms | 2.87 ms | 0.12 ms | 2.98 ms | 2.99 ms | 1.01x |
| `ecdsa:384` | 5 | 2.89 ms | 3.02 ms | 3.02 ms | 0.09 ms | 3.13 ms | 3.16 ms | 1.06x |
| `mldsa44-ed25519` | 5 | 2.99 ms | 3.19 ms | 3.18 ms | 0.15 ms | 3.35 ms | 3.39 ms | 1.12x |
| `rsa:2048` | 5 | 20.62 ms | 34.42 ms | 38.84 ms | 16.50 ms | 56.78 ms | 57.24 ms | 12.08x |
| `rsa:3072` | 5 | 75.82 ms | 143.46 ms | 152.58 ms | 64.05 ms | 221.37 ms | 223.97 ms | 50.35x |
| `rsa:4096` | 5 | 86.58 ms | 220.62 ms | 230.90 ms | 118.07 ms | 372.20 ms | 391.49 ms | 77.42x |


### Sends more bytes during handshake

Since the server sends more public keys.

| Key | Public key file (`.pub`) | Wire pubkey blob | `.pub` vs `ed25519` |
| --- | ---: | ---: | ---: |
| `ed25519` | 82 B | 51 B | 1.0x |
| `ecdsa:256` | 162 B | 104 B | 2.0x |
| `ecdsa:384` | 206 B | 136 B | 2.5x |
| `ecdsa:521` | 254 B | 172 B | 3.1x |
| `rsa:2048` | 382 B | 279 B | 4.7x |
| `rsa:3072` | 554 B | 407 B | 6.8x |
| `rsa:4096` | 726 B | 535 B | 8.9x |
| `mldsa44-ed25519` | 1,850 B | 1,371 B | 22.6x |

### Denial of service vector

An attacker gets to pick the host key, and for DoSing might pick the one that can max CPU time amplification. I've been using ssh-keygen for measuring things, which isn't going to give us relevant figures for this. Most distributions offer ECDSA host keys, so it didn't seem worth looking into.

### Weakest link 

An attacker only (?) has to break one host key. This risk must be balanced with adding keys to provide higher security levels, and to provide longer-term paths to removing weaker, slower algorithms.

### Potential compatibility issues

Adding any functionality can break clients/servers if there's bugs in the implementations.

(Tables were LLM-script generated.)
