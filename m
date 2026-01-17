From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container: won't start
Date: Sat, 17 Jan 2026 05:07:12 +0000
Message-ID: <445648.c3762673701@nixpkgs.nixlore.dev>
In-Reply-To: <445648@nixpkgs.nixlore.dev>
References: <445648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445648#issuecomment-3762673701
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was bitten by this issue today, macOS 26, `container CLI version 0.7.1 (build: release, commit: 420be74)`.

```
2026-01-16 21:05:26.030717-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] starting start
2026-01-16 21:05:26.035406-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] configuring XPC server
2026-01-16 21:05:26.035472-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] initializing plugin loader [installRoot=/run/current-system/sw/]
2026-01-16 21:05:26.035976-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] detecting user plugins directory [path=/run/current-system/sw/libexec/container-plugins]
2026-01-16 21:05:26.039109-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] discovered plugin directory [path=/nix/store/6s09jxh70r9abwgjvl88mbsly3sxjlca-container-0.7.1/bin/plugins]
2026-01-16 21:05:26.039140-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] discovered plugin directory [path=/run/current-system/sw/libexec/container/plugins]
2026-01-16 21:05:26.039297-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] initializing plugins
2026-01-16 21:05:26.039665-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] initializing container service
2026-01-16 21:05:26.041570-0800 0x8192     Info        0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] initializing network service
2026-01-16 21:05:26.042697-0800 0x8192     Error       0x0                  3876   0    container-apiserver: [com.apple.container:APIServer] start failed [error=internalError: "cannot find network plugin"]
```

Looking at the plugin directories that were detected:

```
% ls /run/current-system/sw/libexec/container-plugins
ls: /run/current-system/sw/libexec/container-plugins: No such file or directory
% ls /run/current-system/sw/libexec/container/plugins
ls: /run/current-system/sw/libexec/container/plugins: No such file or directory
% ls /nix/store/6s09jxh70r9abwgjvl88mbsly3sxjlca-container-0.7.1/bin/plugins
ls: /nix/store/6s09jxh70r9abwgjvl88mbsly3sxjlca-container-0.7.1/bin/plugins: No such file or directory
```
