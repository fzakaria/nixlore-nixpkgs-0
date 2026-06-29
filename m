From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Festival support with modules programs and service
Date: Mon, 29 Jun 2026 11:32:46 +0000
Message-ID: <536089.rc3491351363@nixpkgs.nixlore.dev>
In-Reply-To: <536089.rc3487939124@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev> <536089.rc3487939124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089#discussion_r3491351363
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/festival.nix b/nixos/modules/services/audio/festival.nix
> @@ -0,0 +1,151 @@
> [...]
> +    extraSiteInit = mkOption {
> +      type = types.lines;
> +      default = "";
> +      description = ''
> +        Extra Scheme expressions appended to {file}`siteinit.scm` for the server
> +        package. Evaluated after the port setting.
> +        Useful for access control variables such as `server_access_list`,
> +        `server_deny_list`, and `server_passwd`.

From what I have read and heard there is no one way of keeping secrets out of the Nix store.
The way I have implemented `extraSiteInit`, it will place the secret directly in the Nix store.
```nix
    programs.festival = {
      enable = true;
      package = pkgs.festival;
      defaultVoice = voice: voice.us1_mbrola;
      extraVoices =
        voices: with voices; [
          kal_diphone
          rab_diphone
          czech_mbrola_cz2
          upc_ca_bet_hts
        ];
      speechdSupport = true;
    };

    services.festival = {
      enable = true;
      port = 5050;
      extraSiteInit = ''
        (set! server_passwd "test")
      '';
    };

```
This configuration gives a siteinit.scm
`/nix/store/2grv6rga0p3b7q1bhp1hlwsd1d1lp63x-festival-server/lib/siteinit.scm`
```lisp
(require 'czech-mbrola)(set! voice_default 'voice_us1_mbrola)


(set! server_port 5050)
(set! server_passwd "test")

(provide 'siteinit)
```
If I were to implement the `server_passwd` it  should probably be a Lisp snippet that reads a string in from outside the store.
