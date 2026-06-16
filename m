From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Tue, 16 Jun 2026 16:31:37 +0000
Message-ID: <531744.c4721038068@nixpkgs.nixlore.dev>
In-Reply-To: <531744@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#issuecomment-4721038068
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it’s worth

```
def st_mode@ [ +Unsafe +World |- Ptr -- U16 ] {
    running-os match(
        Linux -> 24u, # .. this is all terrible and brittle
        Windows -> 6u,
        Mac -> running-arch Arch.ARM64 = if(4u, 8u),
        _ -> drop 8u
    ) + @U16
}
```

The maker even admits it’s “terrible and brittle”.

I did raise a todo upstream with the info found here.
