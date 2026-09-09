From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Wed, 09 Sep 2026 08:04:43 +0000
Message-ID: <469315.c5598412583@nixpkgs.nixlore.dev>
In-Reply-To: <469315@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#issuecomment-5598412583
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, just came across this and coincidentally I spent a lot of time configuring brave declaratively today. I hope my insight proves useful on this.
> 
> Brave actually supports initial prefs, although the support is not as good as on chromium for example, but it works with a workaround like this:
> 
> ```nix
> braveWithPrefs = pkgs.brave-origin.overrideAttrs (old: {
>   postInstall = (old.postInstall or "") + ''
>     install -Dm644 ${./initial_preferences.json} \
>     $out/opt/brave.com/brave-origin/initial_preferences
>   '';
> });
> ```
> 
> Of course it is not ideal to be included in the module as a patch to the package provided by a user, but would make things simpler to configure.
> 
> Also there is a possibility to make a simple program that on every brave launch sets the preferences to the specified values, so they would always be set, but this definitely should not be included here.
> 
> > Hi lads, not sure if you guys are receving notifications about this PR but I'd like you guys to see this and let me know if there's anything left to do, its been a while and I'd like to work on this :)
> 
> As for things left to do I believe adding search providers would be great, maybe even languages too. Example:
> 
> ```nix
> { pkgs, ... }:
> let
> braveWithPrefs = pkgs.brave-origin.overrideAttrs (old: {
>   postInstall = (old.postInstall or "") + ''
>     install -Dm644 ${./initial_preferences.json} \
>     $out/opt/brave.com/brave-origin/initial_preferences
>   '';
> });
> in
> {
>   programs.brave = {
>     enable = true;
>     package = braveWithPrefs;
> 
>     extensions = [
>       "eimadpbcbfnmbkopoojfekhnkhdbieeh;https://clients2.google.com/service/update2/crx" # Dark Reader
>       "dbepggeogbaibhgnhhndojpepiihcmeb;https://clients2.google.com/service/update2/crx" # Vimium
>     ];
> 
>     searchProviders = {
>       default = {
>         enable = true;
>         searchURL = "https://search.brave.com/search?q={searchTerms}&source=desktop";
>         suggestURL = "https://search.brave.com/api/suggest?q={searchTerms}&rich=true&source=desktop";
>       };
> 
>       siteSearch = [
>         { name = "Nix Packages"; shortcut = ":np"; url = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}"; }
>         { name = "Nix Options"; shortcut = ":no"; url = "https://search.nixos.org/options?channel=unstable&query={searchTerms}"; }
>         { name = "Home Manager"; shortcut = ":hm"; url = "https://home-manager-options.extranix.com/?query={searchTerms}&release=master"; }
>         { name = "YouTube"; shortcut = ":yt"; url = "https://www.youtube.com/results?search_query={searchTerms}"; }
>       ];
>     };
> 
>     languages = {
>       spellcheck = {
>         enable = true;
>         languages = [ "en-US" ];
>       };
> 
>       allowed = [ "en-US" ];
>       forced = [ "en-US" ];
>     };
>   };
> }
> ```

Hello!! thank u for this but the idea of this PR is to make things simple while offering access to core functions of the browser. While we could offer a lot of top-level attrs for configuring the browser, it is simply going to make things harder and complex for maintainers and nixos search (search.nixos.org) would get overwhelmed/spammed with the defined options as well. To avoid both, we can simply group the attr into their respective opt and provide examples so the user knows how and what to do. This makes things simple/easy for all of us! :))
