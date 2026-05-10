From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Sun, 10 May 2026 21:54:41 +0000
Message-ID: <517382.rc3215585236@nixpkgs.nixlore.dev>
In-Reply-To: <517382.rc3199820832@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.rc3199820832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3215585236
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
> @@ -23,14 +23,24 @@
>  $SIG{PIPE} = 'IGNORE';
>  
>  # Read the answers.
> +# Sentinel for empty-string values from lib.kernel.freeform "". The intermediate
> +# format and `make config` cannot represent an empty string answer; we strip the

Yeah, an empty line works at the prompt, but it keeps the existing default rather than setting empty. [`conf_string` falls through to `sym_set_string_value(sym, def)` on `\n`](https://github.com/torvalds/linux/blob/5d6919055dec134de3c40167a490f33c74c12581/scripts/kconfig/conf.c#L323), and typing `""` stores the two literal characters (that's #516936). I couldn't find any input that overrides a non-empty default with empty.
