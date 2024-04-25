From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Thu, 25 Apr 2024 01:12:13 +0000
Message-ID: <306159.c2076127571@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#issuecomment-2076127571
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just FYI as part of our GSoC program, we do have a student who has been looking into ways to better our privilege escalation system while making the process much easier for users. I totally get your concerns 🤝.

what about opening all the device files as root, opening the socket, then using `setuid()` to drop all filesystem permissions?  since permissions are only checked when opening files, not when writing to them, that seems like it would work fairly well, as long as none of the libraries you depend on want to create tempfiles or something similar.

> I wasn't aware of this.. I usually try to keep my code init system independent however I'd be more than happy to add some conditional build flags to enable this for you.

it shouldn't be necessary to make the actual rust code do anything else, just writing a simple service file (i suppose i could actually just do this in the nixos module)
