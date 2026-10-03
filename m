From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nebula: 1.10.3 -> 1.11.1
Date: Sat, 03 Oct 2026 00:00:03 +0000
Message-ID: <556602.c5963357502@nixpkgs.nixlore.dev>
In-Reply-To: <556602@nixpkgs.nixlore.dev>
References: <556602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556602#issuecomment-5963357502
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, we run 1.11.1 for nix.vegas and it's pretty good. I have to PR a patch that fixes connection timeouts on opening the TPM though:

https://github.com/NixVegas/systems/blob/main/pkgs/nebula/pkcs11-cache-client.patch

```
-        //this is not the most performant way to do this (a long-lived client would be better)
-        //but, it works, and helps avoid problems with stale sessions and HSMs used by multiple users. 
```

As it turns out, this causes a lot of Nebula connectivity issues if you use pkcs11, because it's basically one dlopen per handshake and blocks *everything* until it finishes, which geometrically scales with more handshakes, which time out, and so on.
