From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow customising generated autoconfig.js
Date: Mon, 09 Feb 2026 17:19:30 +0000
Message-ID: <488743.rc2783678411@nixpkgs.nixlore.dev>
In-Reply-To: <488743.patch.b3953b613373@nixpkgs.nixlore.dev>
References: <488743@nixpkgs.nixlore.dev> <488743.patch.b3953b613373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488743#discussion_r2783678411
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -542,8 +543,11 @@ let
> [...]
>            mkdir -p "$prefsDir"
> 
> -          echo 'pref("general.config.filename", "mozilla.cfg");' > "$prefsDir/autoconfig.js"
> -          echo 'pref("general.config.obscure_value", 0);' >> "$prefsDir/autoconfig.js"
> +          cat > "$prefsDir/autoconfig.js" << EOF
> +          pref("general.config.filename", "mozilla.cfg");
> +          pref("general.config.obscure_value", 0);
> +          ${extraAutoConfig}

how's this different from `extraPrefs`?
