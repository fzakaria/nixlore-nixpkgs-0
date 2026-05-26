From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl: Not using /etc/
Date: Tue, 26 May 2026 16:12:07 +0000
Message-ID: <472492.c4546034643@nixpkgs.nixlore.dev>
In-Reply-To: <472492@nixpkgs.nixlore.dev>
References: <472492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472492#issuecomment-4546034643
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu 

> Could anyone with a use-case for openssl config please try whether the env var I found can be used to control it? That would solve this issue as env vars are easy enough to scope for any use-case.

Yes, `OPENSSL_CONF=/path/to/custom/openssl.cnf` is the standard way of doing this. Confirm with `man openssl-env` and `man config`.

```
# from `man config`
OPENSSL_CONF=example.cnf openssl asn1parse -genstr OID:1.2.3.4.1
```
```
# from `man openssl-env`
      OPENSSL_CONF, OPENSSL_CONF_INCLUDE
           Specifies  the  path  to  a  configuration  file  and the directory for included files.  See
           config(5).
```

---

Pointing to a global config would only have downsides, in addition to the "rebuilding the world" problem that comes with changing the openssl derivation.
