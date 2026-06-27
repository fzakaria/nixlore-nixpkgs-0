From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Sat, 27 Jun 2026 05:13:23 +0000
Message-ID: <535733.c4815353702@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4815353702
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the analysis.

> I can also open an upstream PR for this guard, together with the `skip-readonly-runtime-dir.patch` change if useful.

Actually, I've already locally applied `skip-readonly-runtime-dir.patch` with the commit signature extracted from 946ec48ea11b539034d491045632cc6f834efec7 (including the author and date), and added further adjustments.

As for the changes in `mwg_pp.awk`, the true upstream is actually [in another repository](https://github.com/akinomyoga/mwg_pp/blob/6eb8bfb0352069da5aba6f143b82a58456c36cc2/src/main.awk#L611-L634).

The call of `print_error()` in the suggested patch for `mwg_pp.awk` causes a failure of the entire processing, but I need to investigate the impact. That is a breaking change and may break the use of `mwg_pp.awk` elsewhere, where a non-zero exit status is allowed. I think the original intent was to mimic the default shell behavior (without `set -e`), in which the exit status does not affect the flow unless `$?` is explicitly referenced. Maybe we should introduce an `mwg_pp` option that is equivalent to `set -e`.
