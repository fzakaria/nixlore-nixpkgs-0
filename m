From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: incus
Date: Sun, 03 May 2026 10:17:21 +0000
Message-ID: <516070.c4365932986@nixpkgs.nixlore.dev>
In-Reply-To: <516070@nixpkgs.nixlore.dev>
References: <516070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516070#issuecomment-4365932986
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the introduction of this option was our attempt to somewhat minimize fallout and confusion due to minio beeing marked as insecure and incus having (pre 7.0) minio as a dependency for it's bucket functionality.
If you're not using the bucket functionality just set `virtualisation.incus.bucketSupport = false;`. Otherwise you need to set it to true and allow the insecure minio.

Also see #514811

We're in the process of dropping that option again in #515853.
