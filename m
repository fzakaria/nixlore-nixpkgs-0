From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add opt-in instruction counting using perf
Date: Tue, 07 Jul 2026 14:48:48 +0000
Message-ID: <538429.rc3537413671@nixpkgs.nixlore.dev>
In-Reply-To: <538429.rc3534513862@nixpkgs.nixlore.dev>
References: <538429@nixpkgs.nixlore.dev> <538429.rc3534513862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538429#discussion_r3537413671
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -203,9 +209,23 @@ let
> [...]
> -            ${singleChunk} "$chunkSize" {} "$evalSystem" "$chunkOutputDir" "$preEvalFile"
> +          runAllChunks() {
> +            seq -w 0 "$seq_end" |
> +              xargs -I{} -P"$cores" \
> +              ${singleChunk} "$chunkSize" {} "$evalSystem" "$chunkOutputDir" "$preEvalFile"
> +          }
> +
> +          if [[ ${if countInstructions then "0" else "1"} -eq 0 ]]; then

Done.
