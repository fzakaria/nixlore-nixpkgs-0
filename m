From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: can't compile from source when sandboxed on aarch64-darwin (Tahoe)
Date: Sun, 26 Jul 2026 20:23:01 +0000
Message-ID: <520441.c5085239665@nixpkgs.nixlore.dev>
In-Reply-To: <520441@nixpkgs.nixlore.dev>
References: <520441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520441#issuecomment-5085239665
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like setting the default value of `smime-CA-file` to `(car (gnutls-trustfiles))` (which actually checks the files in question) is responsible.

Although we can't assume the user has `/etc/static/ssl/certs/ca-certificates.crt` installed (which is the case for nix-darwin users), we should be able to assume `/etc/ssl/cert.pem` will always be present on macOS, so maybe this fix could work:
```
postPatch = prev.postPatch + ''
  substituteInPlace lisp/gnus/smime.el --replace-fail '(car (gnutls-trustfiles))' '"/etc/ssl/cert.pem"'
'';
```

Thoughts?
