From: "alexeytroshkin" <alexeytroshkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] larksuite: init at 7.59.12
Date: Fri, 15 May 2026 21:57:51 +0000
Message-ID: <492376.c4464045580@nixpkgs.nixlore.dev>
In-Reply-To: <492376@nixpkgs.nixlore.dev>
References: <492376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376#issuecomment-4464045580
X-GitHub-Login: alexeytroshkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @adamcolwell!
First of all, thank you so much for maintaining the larksuite package.

I noticed an issue when trying to launch Lark via application launchers (like dmenu, rofi, or desktop environment menus). Clicking the shortcut does nothing, and it exits silently without opening any window.

The problem lies in the substituteInPlace step within installPhase. It currently patches the .desktop file to target the raw binary located inside the opt/ folder:

```nix
substituteInPlace $out/share/applications/bytedance-lark.desktop \
  --replace-fail /usr/bin/bytedance-lark-stable $out/opt/bytedance/lark/bytedance-lark
```

When I try to run it, I get the following error: "bad interpreter: No such file or directory"

This can be fixed by changing the .desktop target to point to a symbolic link generated inside $out/bin/lark . This ensures that launchers always launch the fully packaged version of the application:

```nix
substituteInPlace $out/share/applications/bytedance-lark.desktop \
  --replace-fail /usr/bin/bytedance-lark-stable $out/bin/lark
```

I have tested this modification locally, and Lark now opens perfectly through application launchers. Could you please consider updating the package expression with this fix?
