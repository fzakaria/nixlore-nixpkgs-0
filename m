From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacezero: init at 0.86.01
Date: Sun, 28 Jun 2026 17:05:31 +0000
Message-ID: <534278.c4826795081@nixpkgs.nixlore.dev>
In-Reply-To: <534278@nixpkgs.nixlore.dev>
References: <534278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534278#issuecomment-4826795081
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not really an expert on X11, but from what I can see something like this should work (I think):
> 
> ```nix
> let
>    fonts = makeFontsConf { fontDirectories = [ whatever_fonts ]; };
> in
> {
>   ...
>   nativeBuildInputs = [ makeBinaryWrapper ];
>   postInstall = ''
>     wrapProgram "$out/bin/spacezero" \
>       --set-default FONTCONFIG_FILE "${fonts}"
>   '';
>   ...
> }
> ```

Thanks for suggestion. I tried wrapping the executable with makeFontsConf and setting FONTCONFIG_FILE but unfortunately it didn't appear to affect font loading. The game still follows the same fallback path i.e., gdk_font_load_for_display() eventually selecting -bitstream-courier on my machine, which seems to be suggesting that it bypassing Fontconfig and continuing to use X11 core fonts.

I'll investigate another approach for leagacy X11 font API.
