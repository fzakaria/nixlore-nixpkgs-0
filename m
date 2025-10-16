From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: support darwin platforms
Date: Thu, 16 Oct 2025 14:48:43 +0000
Message-ID: <449760.rc2436311912@nixpkgs.nixlore.dev>
In-Reply-To: <449760.patch.c8fc22bc2aca@nixpkgs.nixlore.dev>
References: <449760@nixpkgs.nixlore.dev> <449760.patch.c8fc22bc2aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449760#discussion_r2436311912
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/linux.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/linux.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  # Thunderbird uses "relrhack" to manually process relocations from a fixed offset
> +  patchelfFlags = [ "--no-clobber-old-sections" ];
> +
> +  patchPhase = ''
> +    # Don't download updates from Mozilla directly
> +    echo 'pref("app.update.auto", "false");' >> defaults/pref/channel-prefs.js
> +  '';

Maybe postPatch?  If you have a good reason to use patchPhase, add related hooks.
