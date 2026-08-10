From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode{,-desktop}: 1.18.13 -> 1.18.16
Date: Mon, 10 Aug 2026 21:53:30 +0000
Message-ID: <550458.rc3753679092@nixpkgs.nixlore.dev>
In-Reply-To: <550458@nixpkgs.nixlore.dev>
References: <550458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550458#discussion_r3753679092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/opencode-disable-smoke-test-during-build.patch b/pkgs/by-name/op/opencode/opencode-disable-smoke-test-during-build.patch
> @@ -0,0 +1,36 @@
> [...]
> +--- a/packages/opencode/script/build.ts
> ++++ b/packages/opencode/script/build.ts
> +@@ -201,19 +201,6 @@ for (const item of targets) {
> +     },
> +   })
> +
> +-  // Smoke test: only run if binary is for current platform
> +-  if (item.os === process.platform && item.arch === process.arch && !item.abi) {

Can't we simply `substituteInPlace` in `postPatch` to force this condition to evaluate to `false`?
