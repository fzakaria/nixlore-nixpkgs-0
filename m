From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Mon, 13 Jul 2026 21:32:32 +0000
Message-ID: <540767.r4688908121@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#pullrequestreview-4688908121
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice work, I didn't know about the `tools::analyze_license` function, so I wrote my own :) But this is almost perfect. Questions:

- Does it pick up when a free license is combined with file-specific restrictions in the  `+file LICENSE` section? 
- I noticed some very popular packages that have only  `+file LICENSE` defined, and they are marked as non-free, while they look free to me at first blink. I also see that debian classifies them as free: [stringi](https://metadata.ftp-master.debian.org/changelogs//main/r/r-cran-stringi/r-cran-stringi_1.8.4-1_copyright), [Rtsne](https://metadata.ftp-master.debian.org/changelogs//main/r/r-cran-rtsne/r-cran-rtsne_0.17-1_copyright) 
How should we handle this? Can we override the meta.license field with a custom override, like we do with buildInputs and others?
