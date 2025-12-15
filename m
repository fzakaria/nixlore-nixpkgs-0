From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix handling of fallback URLs
Date: Mon, 15 Dec 2025 10:44:23 +0000
Message-ID: <470643.rc2618893091@nixpkgs.nixlore.dev>
In-Reply-To: <470643.rc2617401278@nixpkgs.nixlore.dev>
References: <470643@nixpkgs.nixlore.dev> <470643.rc2617401278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470643#discussion_r2618893091
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh

My main concern is how would users access `urls` in `postFetch`. This fix allows accessing it as `"$urls"`, which is compatible with pre-structured-attrs behavior, but
- People and tools would expect `urls` be passed as a Bash array when `[[ -n "${__structuredAttes-}" ]]`.
- `declare -p urls` will show it's a Bash array, but it cnnot be accessed as such.
- If users try to access `urls` in `netrcPhase`, they need to Access it as a Bash array.
