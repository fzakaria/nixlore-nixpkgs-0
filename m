From: "amerinor01" <amerinor01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartero: 0.2.2 -> 0.2.4
Date: Thu, 21 Aug 2025 11:40:04 +0000
Message-ID: <434071.r3140254191@nixpkgs.nixlore.dev>
In-Reply-To: <434071@nixpkgs.nixlore.dev>
References: <434071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434071#pullrequestreview-3140254191
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @0xErwin1,

First of all, thank you for your contribution! I’ve been reviewing the code, and I have a few questions and observations.

To the best of my knowledge, some of the new dependencies may not be necessary. For example, I believe graphene is already included as a Rust dependency and doesn’t need to be added separately.

Additionally, certain dependencies like gdk-pixbuf appear to be required only when building Cartero for macOS. Since we currently only support Linux platforms, these may not be needed at this time. (We can try to implement into darwin)

I also think there’s some duplication with OpenSSL. From what I can tell, the difference between the openssl and openssl_3 derivations is mainly the version. We should probably stick to just one—I think either would work, but unless there’s a compelling reason otherwise, I’d suggest using openssl as it appears to be more up to date.

Unfortunately, I won’t be able to test the GUI in the coming days, so I can only validate things through builds for now. If anything I’ve mentioned doesn’t work as expected, please let me know!
