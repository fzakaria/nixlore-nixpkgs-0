From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roslyn-ls: pin net8/9 versions
Date: Thu, 21 Aug 2025 19:46:18 +0000
Message-ID: <435341.c3211870708@nixpkgs.nixlore.dev>
In-Reply-To: <435341@nixpkgs.nixlore.dev>
References: <435341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435341#issuecomment-3211870708
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Although, i dont strictly understand why what you changed would have changed it
>
> Well I think the difference is that it was building for 9.0.6 before, and now it's building for 9.0.8.
>
> However, I don't understand why that makes it incompatible.
>
> Your logs show 9.0.5 installed in ~ and 9.0.7 installed in /usr/lib.
>
> ```
> ❯ ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
> Failed to load /usr/lib/dotnet/shared/Microsoft.NETCore.App/9.0.7/libcoreclr.so, error: libunwind-x86_64.so.8: cannot open shared object file: No such file or directory
> Failed to bind to CoreCLR at '/usr/lib/dotnet/shared/Microsoft.NETCore.App/9.0.7/'
> Failed to create CoreCLR, HRESULT: 0x80008088
> ```
>
> This is also strange. The wrapper should be forcing it to run on dotnet 10. Could you try:
>
> ```
> bash -x ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
> ```
>
> ?

bash -x ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
nixpkgs on  dotnet-target-framework [!1] took 2s
❯ nix-build -A roslyn-ls
/nix/store/2ksfznkdysr3qhpqsdlc7kiwkicq7ak3-roslyn-ls-5.0.0-2.25371.17

nixpkgs on  dotnet-target-framework [!1]
❯ bash -x ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
+ PATH=:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:
+ [[ :/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin: != *\:\/\n\i\x\/\s\t\o\r\e\/\k\4\4\k\j\n\c\i\6\l\s\j\n\r\3\m\i\g\s\2\5\x\f\l\b\v\n\6\5\1\h\m\-\w\h\i\c\h\-\2\.\2\3\/\b\i\n\:* ]]
+ PATH=:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin
+ PATH=/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin
+ PATH=/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin
+ export PATH
+ PATH=:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:
+ [[ :/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin: != *\:\/\n\i\x\/\s\t\o\r\e\/\i\h\7\7\9\c\h\z\z\a\g\1\n\m\9\1\f\g\n\r\n\d\m\l\4\m\g\h\m\3\l\a\-\c\o\r\e\u\t\i\l\s\-\9\.\7\/\b\i\n\:* ]]
+ PATH=:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:/nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin
+ PATH=/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:/nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin
+ PATH=/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:/nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin
+ export PATH
+ dotnetFromEnv
+ local dotnetPath
+ command -v dotnet
++ which dotnet
+ dotnetPath=/home/tris/.dotnet/dotnet
++ realpath /home/tris/.dotnet/dotnet
+ dotnetPath=/home/tris/.dotnet/dotnet
++ dirname /home/tris/.dotnet/dotnet
+ dotnetPath=/home/tris/.dotnet
+ export DOTNET_ROOT=/home/tris/.dotnet
+ DOTNET_ROOT=/home/tris/.dotnet
+ export DOTNET_ROOT=/home/tris/.dotnet
+ DOTNET_ROOT=/home/tris/.dotnet
+ PATH=:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:/nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin:
+ [[ :/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:/nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin: != *\:\/\n\i\x\/\s\t\o\r\e\/\7\m\a\l\k\p\b\q\j\b\0\z\l\k\s\4\2\9\7\l\n\h\r\r\s\v\f\6\l\v\1\7\-\d\o\t\n\e\t\-\s\d\k\-\w\r\a\p\p\e\d\-\1\0\.\0\.\1\0\0\-\p\r\e\v\i\e\w\.\6\.\2\5\3\5\8\.\1\0\3\/\b\i\n\:* ]]
+ PATH=:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:/nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin:/nix/store/7malkpbqjb0zlks4297lnhrrsvf6lv17-dotnet-sdk-wrapped-10.0.100-preview.6.25358.103/bin
+ PATH=/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:/nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin:/nix/store/7malkpbqjb0zlks4297lnhrrsvf6lv17-dotnet-sdk-wrapped-10.0.100-preview.6.25358.103/bin
+ PATH=/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.dotnet:/home/tris/.config/herd-lite/bin:/home/tris/.bun/bin:/home/tris/go/bin:/home/tris/.turso:/home/tris/.local/share/pnpm:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/bin:/home/tris/.cargo/bin:/home/tris/.local/bin:/home/tris/bin:/home/tris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/tris/.dotnet/tools:/home/tris/.fzf/bin:/nix/store/k44kjnci6lsjnr3migs25xflbvn651hm-which-2.23/bin:/nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin:/nix/store/7malkpbqjb0zlks4297lnhrrsvf6lv17-dotnet-sdk-wrapped-10.0.100-preview.6.25358.103/bin
+ export PATH
+ LD_LIBRARY_PATH=
+ LD_LIBRARY_PATH=
+ LD_LIBRARY_PATH=/nix/store/wpjmnya1ygh2i1z247idby154rjsbyyx-icu4c-76.1/lib
+ LD_LIBRARY_PATH=/nix/store/wpjmnya1ygh2i1z247idby154rjsbyyx-icu4c-76.1/lib
+ LD_LIBRARY_PATH=/nix/store/wpjmnya1ygh2i1z247idby154rjsbyyx-icu4c-76.1/lib
+ export LD_LIBRARY_PATH
+ exec /nix/store/2ksfznkdysr3qhpqsdlc7kiwkicq7ak3-roslyn-ls-5.0.0-2.25371.17/lib/roslyn-ls/Microsoft.CodeAnalysis.LanguageServer --stdio --logLevel=Information --extensionLogDirectory=/tmp
No usable version of libssl was found
[1]    1438878 IOT instruction (core dumped)  bash -x ./result/bin/Microsoft.CodeAnalysis.LanguageServer --stdio
