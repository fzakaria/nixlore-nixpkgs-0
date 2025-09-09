From: "dingdang66686" <dingdang66686@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: enable hardware video decode & improve wayland experience.
Date: Tue, 09 Sep 2025 08:25:37 +0000
Message-ID: <432832.c3269493887@nixpkgs.nixlore.dev>
In-Reply-To: <432832@nixpkgs.nixlore.dev>
References: <432832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432832#issuecomment-3269493887
X-GitHub-Login: dingdang66686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are also some other issues, can they be fixed here as well? For example, the command
> 
> ```shell
> sed -i "s|Exec=.*|Exec=$out/bin/bilibili|" $out/share/applications/*.desktop
> ```
> 
> removes the trailing `%u` parameter. It might be better to use `substituteInPlace` instead.
> 
> In the upstream startup script, there are two parameters: `ELECTRON_FORCE_IS_PACKAGED=true` and `--no-sandbox`. There’s also a `cursor-tool` executable included, which suggests that `autoPatchelfHook` should probably be added.

@qzylinra If I don't get it wrong, `autoPatchelfHook` only works for elf format. Why is it needed for an electron application?
