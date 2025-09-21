From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS AMIs: send whole host public keys
Date: Sun, 21 Sep 2025 18:53:14 +0000
Message-ID: <442408.c3316191074@nixpkgs.nixlore.dev>
In-Reply-To: <442408@nixpkgs.nixlore.dev>
References: <442408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442408#issuecomment-3316191074
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way this works is that the key gets generated on the instance, so the private key isn't handled by anything else.
So no pre-provisioning; just a secure host public key retrieval method.

I imagine the main benefit vs what you're suggesting is that this method requires no other infrastructure to be set up, making it more robust and perhaps easier to configure.

An SSH CA seems mostly independent of key generation, so I imagine you could do both:
1. host key in deployment tool's state for setup
2. CA for other clients' benefit.

> Our AMI has some obscure feature to pre-provision the host-key through user-data which I really want to remove (As it's a terrible idea security wise).

I kind of don't want to argue for making things less secure, but technically pre-provisioning through user data can be faster, because you can configure the client concurrently with server setup. That's not an overriding reason except in pretty limited circumstances, like perhaps automated testing in an account and VPC that are isolated and everything is torn down when done.
