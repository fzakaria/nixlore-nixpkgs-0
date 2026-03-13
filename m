From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 259.3 -> 259.5
Date: Fri, 13 Mar 2026 19:07:12 +0000
Message-ID: <499420.c4057372349@nixpkgs.nixlore.dev>
In-Reply-To: <499420@nixpkgs.nixlore.dev>
References: <499420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499420#issuecomment-4057372349
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp Hm, yea I chose to open the issue on libgudev because it made sense to me for systemd to refuse properties with "spurious characters". But you make a good point that it _could_ just ignore those properties rather than failing to make the device (though I suspect upstream will prefer to filter out invalid properties from the environment in `udev_device_new_from_environment` rather than silently ignoring them in all cases).
> 
> In that case, it's systemd we should be patching, not libgudev, isn't it? Seems like we should decide whose bug it is and patch the bugged package.

I'm inclined to say that the main bug is libgudev not sanitizing the environment in their test, systemd is not expecting this code path to be executed by anything but udev helpers that have restricted environments, and the libgudev test breaks that assumption. The fact that the test succeeded on older versions was kind of by chance.

That being said, I also think that it might make more sense for systemd to simply log a debug message and ignore an invalid environment var, and then continue creating the device. But I wouldn't consider this a bug, necessarily.

I guess the question eventually comes down to how systemd devs expect this API to be used and what guarantees they want to offer there.
