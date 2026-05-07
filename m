From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Thu, 07 May 2026 07:58:59 +0000
Message-ID: <517382.rc3199820832@nixpkgs.nixlore.dev>
In-Reply-To: <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3199820832
X-GitHub-Login: alyssais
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

Surely `make config` can represent an empty string? I'm pretty sure I've answered with the empty string to an interactive `make config` before.
