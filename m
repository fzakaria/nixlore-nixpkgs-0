From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: Use null for IMAGE_VERSION
Date: Tue, 07 Jul 2026 17:13:06 +0000
Message-ID: <539257.rc3538356043@nixpkgs.nixlore.dev>
In-Reply-To: <539257.rc3536606470@nixpkgs.nixlore.dev>
References: <539257@nixpkgs.nixlore.dev> <539257.rc3536606470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539257#discussion_r3538356043
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix

Yes, a nullable attr-name is more efficient than a `//`, which is relevant for "hot" code paths. However, I don't think performance is relevant here?

I think either "define a null value and filter it out after" or "explicitly define a nullable key" are both obvious enough patterns. One is a bit more "automatic" while the other is a bit more "explicit".

No strong preference, but maybe it's better to be explicit here, as you suggest?
