From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NVIDIA version 570.181
Date: Thu, 04 Sep 2025 21:47:25 +0000
Message-ID: <440006.c3255863320@nixpkgs.nixlore.dev>
In-Reply-To: <440006@nixpkgs.nixlore.dev>
References: <440006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3255863320
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@S0AndS0 I have just taken another look at the log you posted originally.

It has the lines

> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   7  358M    7 27.6M    0     0   196k      0  0:31:08  0:02:24  0:28:44     0
       > curl: (56) OpenSSL SSL_read: OpenSSL/3.5.1: error:0A000126:SSL routines::unexpected eof while reading, errno 0

That looks like it tried to download the driver from the us subdomain first (I think, the file size looks correct) and failed for an error other than 404 and then moved on to the regular domain.

So, it looks like drilling down into the Curl (56) error might be needed.
