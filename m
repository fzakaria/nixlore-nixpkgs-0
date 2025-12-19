From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Fri, 19 Dec 2025 14:46:08 +0000
Message-ID: <471851.c3675337461@nixpkgs.nixlore.dev>
In-Reply-To: <471851@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#issuecomment-3675337461
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed the following changes:
- Rename the previously-intermediate variable to `resolvedUrls` to match the naming convention of other variables.
- Use `resolvedUrls` in later fetching instead assigning its value back to `urls`.
  `urls` now stays unchanged as specified in the derivation.
- Improve `testers.invalidateFetcherByDrvHash` to take fixed-point arguments, to handle `pname`, and to use `<pkg>.overrideAttrs` when the fetcher ignores name-arguments.
- Add test case for `showURLs`.
