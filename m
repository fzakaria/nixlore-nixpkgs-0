From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 570.0.0 -> 571.0.0, reduce components.json file size
Date: Sun, 16 Aug 2026 15:15:05 +0000
Message-ID: <529599.c5308123471@nixpkgs.nixlore.dev>
In-Reply-To: <529599@nixpkgs.nixlore.dev>
References: <529599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529599#issuecomment-5308123471
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Djabx As far as I understand, nixpkgs only packages the Linux and Darwin builds of google-cloud-sdk. The Windows/Cygwin/MSYS-only components cannot be installed or used through this package.

Is there any compatibility reason to keep their metadata in `components.json`? Otherwise, removing them avoids advertising components that are unavailable in nixpkgs and reduces the amount of package data that needs to be generated, cached, and transferred for users.

This seems worthwhile in particular because nixpkgs and its package closures are already getting increasingly large.

---

I measured the size impact between the base and head commits:

- `components.json`: 232,992 -> 186,107 bytes (-46,885 bytes, 20.1%)
- gzip-compressed `components.json`: 26,120 -> 21,341 bytes (-4,779 bytes, 18.3%)
- gzip-compressed nixpkgs source archive: 50,630,139 -> 50,626,737 bytes (-3,402 bytes, ~0.0067%)

And here is a list of the tarball sizes for each historical release:

- [`release-23.05`](https://codeload.github.com/NixOS/nixpkgs/tar.gz/refs/heads/release-23.05): 38.97 MB
- [`release-23.11`](https://codeload.github.com/NixOS/nixpkgs/tar.gz/refs/heads/release-23.11): 38.67 MB
- [`release-24.05`](https://codeload.github.com/NixOS/nixpkgs/tar.gz/refs/heads/release-24.05): 43.97 MB
- [`release-24.11`](https://codeload.github.com/NixOS/nixpkgs/tar.gz/refs/heads/release-24.11): 47.44 MB
- [`release-25.05`](https://codeload.github.com/NixOS/nixpkgs/tar.gz/refs/heads/release-25.05): 44.81 MB
- [`release-25.11`](https://codeload.github.com/NixOS/nixpkgs/tar.gz/refs/heads/release-25.11): 48.69 MB
- [`release-26.05`](https://codeload.github.com/NixOS/nixpkgs/tar.gz/refs/heads/release-26.05): 51.06 MB
