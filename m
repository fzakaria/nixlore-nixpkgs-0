From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] botan3: 3.13.0 -> 3.14.1
Date: Fri, 06 Nov 2026 09:22:47 +0000
Message-ID: <583520.rc4490895621@nixpkgs.nixlore.dev>
In-Reply-To: <583520.rc4482701010@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev> <583520.rc4482701010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520#discussion_r4490895621
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chipass/0002-botan-3.14-deterministic-ecdsa.patch b/pkgs/by-name/ch/chipass/0002-botan-3.14-deterministic-ecdsa.patch
> @@ -0,0 +1,27 @@
> [...]
> ++            Botan::PK_Signer signer(privateKey,
> ++                                    *randomGen()->getRng(),
> ++                                    "EMSA1(SHA-256),Deterministic",
> ++                                    Botan::Signature_Format::DerSequence);
> ++#else
> +             Botan::PK_Signer signer(
> +                 privateKey, *randomGen()->getRng(), "EMSA1(SHA-256)", Botan::Signature_Format::DerSequence);
> ++#endif

I opened an issue for KeepassXC while opening this PR with the patch attached. I asked them, what their intended behavior is (keeping deterministic signatures as default -> this patch, or using randomized ones). They settled down on accepting both deterministic and randomized signatures and therefore adapted the tests to cope with the new behavior in Botan 3.14.0 and the old in Botan <= 3.13.0 at the same time. I adapt the PR and use their patch. Sorry for answering late I was at work and traveling after opening this PR.
