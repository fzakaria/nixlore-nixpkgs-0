From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoVendor: make crates.io URL configurable
Date: Fri, 07 Aug 2026 16:06:15 +0000
Message-ID: <537057.c5219339625@nixpkgs.nixlore.dev>
In-Reply-To: <537057@nixpkgs.nixlore.dev>
References: <537057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537057#issuecomment-5219339625
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and sorry. I had my notifications piled up and didn't get to actually reviewing this.

I have a WIP PR refactoring the fetcher: https://github.com/NixOS/nixpkgs/pull/399775
It allows registry sources other than crates.io to be used, (though I didn't implement authentication, I'll do that if people need it).

The PR adds a function `fetch_dl_for_registry_source` which fetches the `config.json` file from the registry and then reads the `.dl` attribute from it, which gives back the url to download packages from.
This allows us to not hardcode the download url anywhere and also support non-crates.io registries.

So if this ever gets merged (I still have things to fix with it), we'd probably have to add a way to override any of the registries.

So I recommend that instead of doing it via an env-var, I say that we pass a `registry-dl-override.json` to the fetcher, which can be parsed by it.
If a key exists it it, the value will override the `dl` provided by `config.json` (or the hard-coded value ATM)

e.g.
```
{
  "registry+https://github.com/rust-lang/crates.io-index": "https://static.crates.io/crates",
  "registry+https://github.com/rust-lang/staging.crates.io-index.git": "https://static.staging.crates.io/crates"
}
```

(Note that these are the original `dl` values, but you would be able to put in anything)

Of course this json file would be generated from a nix attrset.

If you want to you could also take my `make_download_url_for_tarball` so that you can use a download url that is not of the form `{baseDlUrl}/{crate}/{version}/download`


---


On a separate note: please provide some of your justification for why your change would be beneficial to have. Is it only for people who have bad connection to the main mirror, or maybe some other reason?
