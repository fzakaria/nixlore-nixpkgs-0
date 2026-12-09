From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri: 2.12.6 -> 2.13.0
Date: Wed, 09 Dec 2026 09:47:51 +0000
Message-ID: <596864.rc4854546704@nixpkgs.nixlore.dev>
In-Reply-To: <596864@nixpkgs.nixlore.dev>
References: <596864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596864#discussion_r4854546704
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
> @@ -63,6 +63,7 @@ tauriBuildHook() {
>  
>      concatTo tauriFlagsArray tauriBuildFlags
>  
> +    @gstPluginEnv@

I would prefer if we don't need an extra environment variable, especially as upstream went a different way. Let's rather just patch out the binary bundling for NixOS, and keep using our existing bundling approach.
