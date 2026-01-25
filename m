From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/adguardhome: config corrupted on restart when blocking disabled
Date: Sun, 25 Jan 2026 21:57:38 +0000
Message-ID: <483743.c3797303093@nixpkgs.nixlore.dev>
In-Reply-To: <483743@nixpkgs.nixlore.dev>
References: <483743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483743#issuecomment-3797303093
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to use the Adguard blocklists with Unbound?

Sure.

Is it a custom one or is it one you downloaded from the internet? [OISD](https://oisd.nl/) for instance has blocklists for Unbound.

Either way, if it's a custom one or there's no known Unbound version, you should be able to convert it to a list of local zones for unbound.

To block a zone, you do:
```local-zone: "leaf.branch.toplevelzone." always_null```

All top level domains are a branch of the root domain, which is why all top level zones end with a dot.

Therefore, if you want to block all `.com` domains, you block the `.com` zone:
```local-zone: "com." always_null```

If you want to block the entirety of Google, you can do:
```local-zone: "google.com." always_null```


When you block a zone, any questions at that zone's level or further down the branch will be instantly answered with 0.0.0.0 by Unbound, regardless of what the actual nameserver has in its database.

To block multiple zones, all you have to do is add another `local-zone` entry, in a new line, like so:
```
# I HATE google. My household will only use Microsoft!!!!!!!!!!
local-zone: "google.com." always_null

# Facebook? Zuckerberg BTFO!
local-zone: "instagram.com." always_null
local-zone: "facebook.com." always_null
local-zone: "whatsapp.com." always_null
local-zone: "meta.com." always_null

# I heard about "Linux ISOs", Kali Linux, and this hackerman Richard Stallman. I ain't raising no hacker criminals!
local-zone: "nixos.org." always_null
local-zone: "debian.org." always_null
local-zone: "gentoo.org." always_null
local-zone: "archlinux.org." always_null
local-zone: "ubuntu.com." always_null
local-zone: "fedoraproject.org." always_null
local-zone: "redhat.com." always_null
local-zone: "github.com." always_null
```

I hope i've saved you time you otherwise would've spent reading RFCs 1034 and 1035 for ARPANET.
