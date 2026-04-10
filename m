From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Fri, 10 Apr 2026 00:55:22 +0000
Message-ID: <471330.c4219020009@nixpkgs.nixlore.dev>
In-Reply-To: <471330@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#issuecomment-4219020009
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who wants to understand the difference in algorithms between `enableRecommendedAlgorithms = true` and `enableRecommendedAlgorithms = false`, here's how to find it:
```
$ nix build .#nixosTests.openssh.nodes.server.system.build.etc -o etc-nixos-recommended
$ nix build .#nixosTests.openssh.nodes.server-default-algorithms.system.build.etc -o etc-upstream
$ SSHD=$(nix build .#pkgs.openssh.out --no-link --print-out-paths)/bin/sshd
$ diff <($SSHD -f etc-upstream/etc/ssh/sshd_config -G | grep -Ei 'KexAlgorithms|Ciphers|MACs') <($SSHD -f etc-nixos-recommended/etc/ssh/sshd_config -G | grep -Ei 'KexAlgorithms|Ciphers|MACs')
1,3c1,3
< ciphers chacha20-poly1305@openssh.com,aes128-gcm@openssh.com,aes256-gcm@openssh.com,aes128-ctr,aes192-ctr,aes256-ctr
< macs umac-64-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com,hmac-sha1-etm@openssh.com,umac-64@openssh.com,umac-128@openssh.com,hmac-sha2-256,hmac-sha2-512,hmac-sha1
< kexalgorithms mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521
---
> ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
> macs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,umac-128-etm@openssh.com
> kexalgorithms mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group-exchange-sha256
```
Here's the output with a fancier diff tool (red is upstream, green is with `enableRecommendedAlgorithms`):

https://github.com/user-attachments/assets/bab337bb-b4d3-4bd7-9129-0cef33c0c371
```

(That's `nix run .#pkgs.delta -- --hunk-header-style omit <($SSHD -f etc-upstream/etc/ssh/sshd_config -G | grep -Ei MACs) <($SSHD -f etc-nixos-recommended/etc/ssh/sshd_config -G | grep -Ei MACs)` for anyone that wants to copypaste it.)
