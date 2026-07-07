From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add opt-in instruction counting using perf
Date: Tue, 07 Jul 2026 14:40:15 +0000
Message-ID: <538429.rc3537351289@nixpkgs.nixlore.dev>
In-Reply-To: <538429.rc3534543673@nixpkgs.nixlore.dev>
References: <538429@nixpkgs.nixlore.dev> <538429.rc3534543673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538429#discussion_r3537351289
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -203,9 +209,23 @@ let
> [...]
> +          }
> +
> +          if [[ ${if countInstructions then "0" else "1"} -eq 0 ]]; then
> +            export seq_end cores chunkSize evalSystem chunkOutputDir preEvalFile
> +            export -f runAllChunks
> +            perf stat \
> +              --event instructions:u --field-separator , --output "$chunkOutputDir"/perf-output-file \
> +              bash -c runAllChunks

Good question. Running on my machine without countInstructions:
```
user 0m4.157s
sys	0m3.634s
```
And with countInstructions:
```
user 0m4.226s
sys	0m3.720s
```
In real-time, the difference is fairly hard to notice. The thing you _can_ notice is the increased memory consumption, so if needed, we could decrease the frequency of profiling. Right now, I just have it set to the default.
