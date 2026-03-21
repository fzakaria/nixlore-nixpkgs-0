From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Sat, 21 Mar 2026 17:08:31 +0000
Message-ID: <501979.c4103738117@nixpkgs.nixlore.dev>
In-Reply-To: <501979@nixpkgs.nixlore.dev>
References: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979#issuecomment-4103738117
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looking at this more closely, I don't think this is the right fix if the aim is to match `cargo vendor`.

`cargo vendor` deduplicates to:

```toml
[source."git+https://github.com/pop-os/dbus-settings-bindings"]
git = "https://github.com/pop-os/dbus-settings-bindings"
replace-with = "vendored-sources"
```

I'll switch to a draft for now.
