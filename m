From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openv3: OpenVPN requires but does not create nobody group
Date: Tue, 04 Nov 2025 10:49:55 +0000
Message-ID: <454389.c3485287620@nixpkgs.nixlore.dev>
In-Reply-To: <454389@nixpkgs.nixlore.dev>
References: <454389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454389#issuecomment-3485287620
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only legitimate use of `nobody:nogroup` is mapping missing users/groups from a remote NFS share (see #55370). So if you don't use NFS it's normal that these are not created.

I don't know much about how OpenVPN works, but it looks fishy and likely abusing these uids. The proper solution would be to create a dedicated uid/gid and configure or patch OpenVPN to use them.
