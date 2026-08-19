From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-goodix
Date: Wed, 19 Aug 2026 13:40:12 +0000
Message-ID: <548503.c5342959262@nixpkgs.nixlore.dev>
In-Reply-To: <548503@nixpkgs.nixlore.dev>
References: <548503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548503#issuecomment-5342959262
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly no dice on the fingerprint sensor drivers, at least not for the 9300 (yours) or the 9500 (mine). However, I did find that the `debian/copyright` file from Launchpad lists the license of the driver to be:

```
Copyright: Copyright (c) 2020, Shenzhen Goodix Technology Co.,Ltd. (“Goodix”)  All rights reserved.
License: Proprietary
 Redistribution and use in binary form, without modification, are permitted provided that the following conditions are met:
 .
 .
 Redistributions must reproduce the above copyright notice and the following disclaimer in the documentation and/or other materials       provided with the distribution.
 .
 Neither the name of Goodix nor the names of its suppliers may be used to endorse or promote products derived from this software without specific prior written permission from Goodix.
 .
 No reverse engineering, decompilation, or disassembly of this software is permitted.
Disclaimer:
 THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE HEREBY DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

With that in mind, perhaps a mirror can be created. Given they've dropped support for this device, we could use a hash to ensure that the download wasn't compromised, and wouldn't need to worry about said hash needing to change.
