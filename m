From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rancher: make preloaded images detect derivation changes
Date: Wed, 16 Sep 2026 19:21:05 +0000
Message-ID: <552640.c5703219696@nixpkgs.nixlore.dev>
In-Reply-To: <552640@nixpkgs.nixlore.dev>
References: <552640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552640#issuecomment-5703219696
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we need to make sure that i.e. k3s and rke support subfolders and symlinks

I agree, but this is already covered in other tests. The majority of our tests import container images.

I'm not opposed to having a test for this, however, we should at least combine some tests after/if https://github.com/NixOS/nixpkgs/pull/552325 and https://github.com/NixOS/nixpkgs/pull/520433 land as well. Spinning up a whole cluster in tests takes some time, especially if each test runs 8 times during a bump (4 versions x 2 distributions).
