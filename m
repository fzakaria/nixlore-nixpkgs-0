From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Sat, 06 Dec 2025 12:16:20 +0000
Message-ID: <458502.rc2594791810@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516108272@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516108272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2594791810
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Create a string containing all bytes from 0x01 to 0xFF.
> +  # We do this by reading a pre-generated binary file that contains all these bytes.
> +  # This is necessary because Nix doesn't provide a way to construct arbitrary
> +  # byte values programmatically - we can only work with strings that come from
> +  # external sources (files, environment variables, etc.).
> +  allBytesFile = ./all-bytes-except-null.bin;
> +  allBytes = builtins.readFile allBytesFile;

I think this depends a little on both context and style.

For me, I usually question any binding that is only used once. Espcaially trivial bindings.

For example, in your latest code you have `stringItemTableAttrs` which is used to produce `byteToStringItemTable`. IMO, `byteToStringItemTable` is a valid binding that gets used elsewhere, while `stringItemTableAttrs` itself doesn't really make sense as a named binding in its own right.

While binding names can be useful for creating self-documenting code, they also raise the question "why is this thing assigned to a binding"; whenever something has a `let` binding, I now need to check for references to that variable throughout the expression to fully understand the code.

Therefore it's _often_ more readable to inline trivial expressions that are only used once.

In the above example, `byteToStringItemTable = builtins.listToAttrs ( ... )` is fairly self-explanatory without `stringItemTableAttrs` being named, so I question whether `stringItemTableAttrs` needs to exist.

In general, it's always a judgement call what is the most readable approach. I'm only giving you _my_ perspective.
