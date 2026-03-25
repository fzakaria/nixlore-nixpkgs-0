From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: 3.19 -> 3.21
Date: Wed, 25 Mar 2026 12:48:27 +0000
Message-ID: <502793.c4126344006@nixpkgs.nixlore.dev>
In-Reply-To: <502793@nixpkgs.nixlore.dev>
References: <502793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502793#issuecomment-4126344006
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use `nss_wrapper` during tests to fix the nix sandbox's `/etc/passwd` which has literal quotes around the home directory field, causing imap4d's new `mu_homedir_assert` (3.21) to fail `stat()` on `"/build"`

Eh?  It doesn't for me:

```
% cat result                    
root:x:0:0:Nix build user:/build:/noshell
nixbld:x:1000:100:Nix build user:/build:/noshell
nobody:x:65534:65534:Nobody:/:/noshell
```

As it stands, we can no longer build this package for musl, which doesn't have NSS.
