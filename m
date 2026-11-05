From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] botan3: 3.13.0 -> 3.14.1
Date: Thu, 05 Nov 2026 15:53:03 +0000
Message-ID: <583520.rc4482701010@nixpkgs.nixlore.dev>
In-Reply-To: <583520.r5787847914@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev> <583520.r5787847914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520#discussion_r4482701010
X-GitHub-Login: provokateurin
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

Please submit this upstream. I'm unable to judge if this change is correct or not. If upstream accepts this patch, I'm fine with including it as a patch or as part of the next release.
