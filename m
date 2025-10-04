From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package uv to have uvx alias
Date: Sat, 04 Oct 2025 20:25:32 +0000
Message-ID: <448616.rc2404157738@nixpkgs.nixlore.dev>
In-Reply-To: <448616.patch.8f4e59964a8a@nixpkgs.nixlore.dev>
References: <448616@nixpkgs.nixlore.dev> <448616.patch.8f4e59964a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448616#discussion_r2404157738
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -52,6 +52,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
>          --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
>          --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
> +
> +        # Add uvx alias
> +        mkdir -p $out/bin

That already exists for me:

```
~/git/nixpkgs remotes/upstream/release-25.05
% nix-build -A uv
this path will be fetched (10.00 MiB download, 40.12 MiB unpacked):
  /nix/store/rjx0gy4cl4wp2wmibkb3yjpzw8kb7rk6-uv-0.7.22
copying path '/nix/store/rjx0gy4cl4wp2wmibkb3yjpzw8kb7rk6-uv-0.7.22' from 'https://hetzner-cache.numtide.com'
┏━━━ Downloads
┗━ ∑ ↓ 0 │ ↓ 0 │ ⏸ 1 │ Finished at 22:25:00 after 7s
/nix/store/rjx0gy4cl4wp2wmibkb3yjpzw8kb7rk6-uv-0.7.22

~/git/nixpkgs remotes/upstream/release-25.05 8s
% ls -la ./result/bin/uvx
.r-xr-xr-x@ 419k root 55 years 󰡯 ./result/bin/uvx
```
