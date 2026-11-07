From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Sat, 07 Nov 2026 16:34:47 +0000
Message-ID: <583203.c6709935056@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6709935056
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have traced logs from a few configurations;

[kernel 7_2 with iwd](https://gist.github.com/jadewilk/67752926c28b2265e6f5c63c42d7f3f2)
does not work

[kernel 7_3 with iwd](https://gist.github.com/jadewilk/27ebe54d8f2d298a78d7d096c305c261)
all cipher suites are unsupported - i believe this is the af_alg bug we have found already above

[kernel 7_3 with the kernel patch above for iwd](https://gist.github.com/jadewilk/29741a7b8166765580aa502ae4b2c13a)
does not work. identical to 7_2. no obvious cipher issues like with 7_3 mainline.

[wpa supplicant on kernel 7_3](https://gist.github.com/jadewilk/5b92dfa2a52cc7de6daaabf2e5cd93ef)
works. log is long. grep for 'OpenSSL: Peer certificate'.
certificates are verified fine.
