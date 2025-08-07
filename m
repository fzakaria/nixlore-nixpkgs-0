From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscad: OpenSCAD requires NixGL but fails to fully launch from .desktop entry on non-NixOS (Crostini/Wayland) without explicit environment variable injection
Date: Thu, 07 Aug 2025 22:08:21 +0000
Message-ID: <431627.c3165989286@nixpkgs.nixlore.dev>
In-Reply-To: <431627@nixpkgs.nixlore.dev>
References: <431627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431627#issuecomment-3165989286
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Care to elaborate? 

Please reread https://github.com/NixOS/nixpkgs/issues/431627#issuecomment-3165241733

>  What would you need to be shown to see that what has been described is what has been observed?

What has been _described_ is pretty limited and can be believed because I always trust Google to mess everything up in a new way. The attempt at analysis, though, sounds like overinterpretation of insufficient data, a bit in the style of misused LLMs. 

To collect some more context, I would start by trying to change and trace the wrapper script. `set > $HOME/$(+%Y%m%d-%H%M%S).env` should save the current environment (I guess the environment at the beginning of the script is more interesting). Are WAYLAND_DISPLAY and XDG_RUNTIME_DIR unset at the beginning? What happens when you add XDG_RUNTIME_DIR (only) to the environment? Does this break anything with the override? Without the override?
