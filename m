From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nsswitch: Resolution of MDNS/LLMNR domain names often returns invalid addresses
Date: Sun, 09 Aug 2026 20:24:18 +0000
Message-ID: <550640.c5233673519@nixpkgs.nixlore.dev>
In-Reply-To: <550640@nixpkgs.nixlore.dev>
References: <550640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550640#issuecomment-5233673519
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot again about that one 🙈 

Regarding filtering out the link-local addresses in nsncd, I don't immediately see a way in which it could backfire. I did not spend a lot of time thinking about corner cases though (could we break some localhost resolution doing this?). Feel free to open an upstream issue to discuss that further.

----------------------------------------
Now, for your SSH failure, I'm a bit puzzled. I also use the networkd mDNS features to connect to my lan boxes, I do not hit your ssh issue, it correctly and consistently falls back on the ipv4 stack:

In your setup, is my-cute-box.local dual stack or is it v6-only?

```console
~ » resolvectl query my-cuter-box.local   
my-cuter-box.local: 192.168.1.11                   -- link: wlp166s0
                xxx.xxx.xxx.xxx    (redacted)            -- link: wlp166s0

-- Information acquired via protocol mDNS/IPv4 in 263.8ms.
-- Data is authenticated: no; Data was acquired via local or encrypted transport: no
-- Data from: network
---------------------------------------------------------------------------------------------
~ » ssh picnoir@my-cuter-box.local
^ fine
```
