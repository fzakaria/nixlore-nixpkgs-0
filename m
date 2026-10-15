From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rv: init at 0.23.1
Date: Thu, 15 Oct 2026 08:14:01 +0000
Message-ID: <573525.r5530071710@nixpkgs.nixlore.dev>
In-Reply-To: <573525@nixpkgs.nixlore.dev>
References: <573525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573525#pullrequestreview-5530071710
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

TLDR: Looks good to me :)

Thanks :)
It works nicely. I have built the example project from the docs:

```toml
[project]
name = "my first rv project"
r_version = "4.6"

# any repositories, order matters
repositories = [
    { alias = "PPM", url = "https://packagemanager.posit.co/cran/latest" },
]

# top level packages to install
dependencies = [
    "dplyr",
    { name = "ggplot2", install_suggestions = true}
]
```
Naturally it needs a lot of system dependencies like `libuv`, `curl`, `openssl`, `libxml2` etc. This makes it a little tedious. But that's just how nix works and I guess sometimes if working collaboratively we need to use things like `rv` and `renv` and cannot rely solely on nix.

Reviewed-by: BerriJ <BerriJ@users.noreply.github.com>
