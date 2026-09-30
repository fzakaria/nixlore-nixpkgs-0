From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix-tlspol: 1.10.0 -> 1.11.0
Date: Wed, 30 Sep 2026 04:37:34 +0000
Message-ID: <538782.c5904138100@nixpkgs.nixlore.dev>
In-Reply-To: <538782@nixpkgs.nixlore.dev>
References: <538782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538782#issuecomment-5904138100
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt  This PR introduced a regression:

... added a postfix-tlspol.socket unit but left RuntimeDirectory = "postfix-tlspol" on the service unit. Both units now claim /run/postfix-tlspol:

postfix-tlspol.socket → ListenStream=/run/postfix-tlspol/tlspol.sock (creates the file once, via socket activation)
postfix-tlspol.service → RuntimeDirectory=postfix-tlspol
When the service stops or restarts, systemd removes its runtime directory — which unlinks the socket file the socket unit created.
```
postfix/smtp[910338]: warning: connect to /run/postfix-tlspol/tlspol.sock: No such file or directory
postfix/smtp[910338]: warning: table socketmap:unix:/run/postfix-tlspol/tlspol.sock:QUERYwithTLSRPT lookup error: No such file or directory
...
postfix/smtp[910338]: warning: TLS policy lookup for gmx.at/mx00.emig.gmx.net: client TLS configuration problem
```
and ultimately
```
This is the mail system at host <redacted>

I'm sorry to have to inform you that your message could not
be delivered to one or more recipients. It's attached below.

For further assistance, please send mail to postmaster.

If you do so, please include this problem report. You can
delete your own text from the attached returned message.

                   The mail system

<redacted@gmx.at>: client TLS configuration problem
```
