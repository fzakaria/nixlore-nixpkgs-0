From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multipass: failed to open file multipass_root_cert.pem
Date: Tue, 02 Sep 2025 11:50:37 +0000
Message-ID: <439105.c3244992645@nixpkgs.nixlore.dev>
In-Reply-To: <439105@nixpkgs.nixlore.dev>
References: <439105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439105#issuecomment-3244992645
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built multipass from your PR and used it as package for the multipass service, same issue: 🤔 

```
✗ multipass help
[error] [client] Caught an unhandled exception: failed to open file '/var/lib/multipass/config/multipassd/multipass_root_cert.pem': Permission denied(13)
```

Maybe I resolved if for me by setting permissions manually for all paths in `/usr/local/share/ca-certificates` 🤔
I thought since the cert was then in `/usr/local/etc/multipassd/multipass_root_cert.pem` this doesn't count as side effect.
