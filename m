From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] impacket: enable OpenSSL legacy provider in wrappers
Date: Thu, 19 Feb 2026 15:20:13 +0000
Message-ID: <483866.c3927944318@nixpkgs.nixlore.dev>
In-Reply-To: <483866@nixpkgs.nixlore.dev>
References: <483866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483866#issuecomment-3927944318
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain why that is required? What fixes this?

So to clarify without OpenSSL legacy you get into these issues with impacket and other tools that need legacy OpenSSL:
```bash
[*] Encryption required, switching to TLS
[-] [(‘SSL routines’, ‘’, ‘legacy sigalg disallowed or unsupported’)]
```
Which is exactly this issue here:
https://github.com/NixOS/nixpkgs/issues/255563

As @Letgamer already mentioned the same patch was also done to evil-winrm in order to allow the tool to work: https://github.com/NixOS/nixpkgs/pull/452021

We should patch all impacket tools to allow OpenSSL legacy providers as well as other applications needed for Pentesting Windows environments that rely on these legacy ciphers as well. Because otherwise these tools simply don't work.
