From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Wed, 28 Oct 2026 18:53:03 +0000
Message-ID: <576513.c6477773532@nixpkgs.nixlore.dev>
In-Reply-To: <576513@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#issuecomment-6477773532
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm generally in favor of having a global system-wide CA store.

My only concern with this is on how it will interfere with potential sandboxes. For the Nix build sandbox it is probably not a big deal because it runs without internet access and TLS certificates signed by canonical CAs in unit tests are rare.
It should also not be a big deal for applications either, as I quite often find myself allowing read access to `/etc/ssl/certs`.
