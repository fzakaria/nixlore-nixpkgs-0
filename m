From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 10.1p1 -> 10.2p1
Date: Sat, 11 Oct 2025 07:59:13 +0000
Message-ID: <450658.c3393041471@nixpkgs.nixlore.dev>
In-Reply-To: <450658@nixpkgs.nixlore.dev>
References: <450658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450658#issuecomment-3393041471
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
* [sshd(8)](https://man.openbsd.org/sshd.8): don't PAM_RHOST if the remote host is the "UNKNOWN"
   placeholder name. Avoids potential hangs in some PAM modules as
   they try to resolve it. Note, [sshd(8)](https://man.openbsd.org/sshd.8) only uses the "UNKNOWN"
   name when the connection is not on an IPv4 or IPv6 socket.
```

I think this should close #430737.
