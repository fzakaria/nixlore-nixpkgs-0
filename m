From: "iamtoaster" <iamtoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge: TUN is blocked by nftables by default
Date: Tue, 13 Jan 2026 00:53:20 +0000
Message-ID: <477636.c3741277399@nixpkgs.nixlore.dev>
In-Reply-To: <477636@nixpkgs.nixlore.dev>
References: <477636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477636#issuecomment-3741277399
X-GitHub-Login: iamtoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to GVisor did not help, even after restarting the app/whole system. I tried https://github.com/NixOS/nixpkgs/pull/472644, also with GVisor, even enabled the new 'Auto Redirect' option (see below). Unfortunately, nothing changed in the slightest. Still dropped at rpfilter.

https://github.com/user-attachments/assets/813528e3-f144-470e-b3cb-8d50b8d8c8d9

While testing, I noticed that the problem seems to be with DNS resolution. I can run `curl 1.1.1.1` just fine, but trying to access a domain, for example, `curl icanhazip.com`, gives the previously described results. If I provide the dns resolution myself, for example `curl --resolve icanhazip.com:443:104.16.185.241 https://icanhazip.com`, it works as expected too. I tried tinkering with DNS overwrite options in clash to see if maybe that could fix the problem, but no luck.
