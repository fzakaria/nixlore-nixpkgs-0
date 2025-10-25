From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Rust Tarmageddon (CVE-2025-62518)
Date: Sat, 25 Oct 2025 09:42:36 +0000
Message-ID: <455265.c3446423401@nixpkgs.nixlore.dev>
In-Reply-To: <455265@nixpkgs.nixlore.dev>
References: <455265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455265#issuecomment-3446423401
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've manually derived the attribute paths for the majority of files under `Files outside by-name or python-modules where the package attribute wasn't detected because I don't know how` and re-ran the script on them. A few of them are still left where the lockfile could not be detected, but of the others, none is depending on async-tar/tokio-tar/astral-tokio-tar.

Edit: manually checked all "other" packages where the lockfile could not be determined automatically, but the remaining packages mentioned for by-name and python still need to be checked

Edit 2: Further reduced the list of packages to be checked manually by scanning `${package.cargoDeps}/Cargo.lock` where possible
