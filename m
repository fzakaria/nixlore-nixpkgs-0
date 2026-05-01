From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Fri, 01 May 2026 08:19:32 +0000
Message-ID: <514826.rc3172581919@nixpkgs.nixlore.dev>
In-Reply-To: <514826.rc3167949236@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.rc3167949236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3172581919
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,97 +1,218 @@
> [...]
> +  buildInputs = [ pcsclite ];
> +
> +  postInstall = ''
> +    # Bash completion: patch two clap_complete quirks:
> +    #   1. Add `compopt -o filenames` so path arguments complete correctly.
> +    #   2. Replace $2 (bash-tokenized word) with the actual typed text up to
> +    #      the cursor, so arguments with spaces (e.g. --reader "Yubico YubiKey
> +    #      OTP+FIDO+CCID 00 00") complete correctly.

Noted. I'll look at this separately. But would prefer not to block on it.
